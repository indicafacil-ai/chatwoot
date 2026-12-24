require 'rails_helper'

RSpec.describe 'Rack::Attack throttled response', type: :request do
  let(:env) { { 'REMOTE_ADDR' => '203.0.113.7' } }
  let(:params) { { email: 'throttled@example.com', password: 'wrong-password' } }

  around do |example|
    original_store = Rack::Attack.cache.store
    original_enabled = Rack::Attack.enabled
    Rack::Attack.cache.store = ActiveSupport::Cache::MemoryStore.new
    Rack::Attack.enabled = true
    example.run
  ensure
    Rack::Attack.enabled = original_enabled
    Rack::Attack.cache.store = original_store
  end

  it 'returns JSON with a Retry-After header once a throttle trips' do
    travel_to(Time.zone.at(1_699_999_920)) do
      5.times { post '/auth/sign_in', params: params, env: env }
      expect(response).not_to have_http_status(:too_many_requests)

      post '/auth/sign_in', params: params, env: env
    end

    expect(response).to have_http_status(:too_many_requests)
    expect(response.media_type).to eq('application/json')
    expect(response.headers['Retry-After']).to eq('180')
    expect(response.parsed_body).to eq('error' => 'Too many requests. Retry after 180 seconds.', 'retry_after' => 180)
  end

  it 'counts verification attempts per user across alternate encodings of the same token' do
    mfa_token = Mfa::TokenService.new(user: create(:user)).generate_token

    travel_to(Time.zone.at(1_699_999_920)) do
      # The bare token and its one correct padding: the only two spellings jwt 3.x verifies.
      10.times do |i|
        post '/auth/sign_in', params: { mfa_token: "#{mfa_token}#{'=' * (i % 2)}", otp_code: '000000' },
                              env: { 'REMOTE_ADDR' => "198.51.100.#{i + 1}" }
        expect(response).to have_http_status(:bad_request)
      end

      post '/auth/sign_in', params: { mfa_token: "#{mfa_token}=", otp_code: '000000' }, env: { 'REMOTE_ADDR' => '198.51.100.99' }
    end

    expect(response).to have_http_status(:too_many_requests)
  end

  it 'never checks a code against a wrongly padded token' do
    mfa_token = Mfa::TokenService.new(user: create(:user)).generate_token
    allow(Mfa::AuthenticationService).to receive(:new).and_call_original

    (2..5).each do |i|
      post '/auth/sign_in', params: { mfa_token: "#{mfa_token}#{'=' * i}", otp_code: '000000' }, env: { 'REMOTE_ADDR' => "198.51.100.#{i}" }
      expect(response).to have_http_status(:unauthorized)
    end

    expect(Mfa::AuthenticationService).not_to have_received(:new)
  end

  # Upstream runs Rails 8.0, which ignores the header and counts the request. Ours runs 8.1, which
  # refuses it: a Forwarded that disagrees with X-Forwarded-For never gets as far as the counter.
  it 'refuses a client-supplied Forwarded header that disagrees with the proxy' do
    proxied_env = { 'REMOTE_ADDR' => '10.0.0.1', 'HTTP_X_FORWARDED_FOR' => '203.0.113.7' }

    expect { post '/auth/sign_in', params: params, env: proxied_env.merge('HTTP_FORWARDED' => 'for=198.51.100.1') }
      .to raise_error(ActionDispatch::RemoteIp::IpSpoofAttackError)
  end

  it 'throttles by client ip behind a proxy' do
    travel_to(Time.zone.at(1_699_999_920)) do
      6.times { post '/auth/sign_in', params: params, env: { 'REMOTE_ADDR' => '10.0.0.1', 'HTTP_X_FORWARDED_FOR' => '203.0.113.7' } }
    end

    expect(response).to have_http_status(:too_many_requests)
  end
end
