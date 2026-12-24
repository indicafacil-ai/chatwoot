module ActiveJobArgumentFilter
  FILTER = ActiveSupport::ParameterFilter.new([:secret, :password, :api_key, :otp_code, :certificate, /(?<!website_)token/i])

  # Rails 8.1 also publishes jobs as structured events, with the arguments as they are.
  module StructuredEvents
    def emit_event(name, payload = nil, caller_depth: 1, **)
      payload = payload.merge(arguments: ActiveJobArgumentFilter.filter(payload[:arguments])) if payload.is_a?(Hash) && payload.key?(:arguments)

      super(name, payload, caller_depth: caller_depth + 1, **)
    end
  end

  def self.filter(argument)
    case argument
    when Hash then FILTER.filter(argument)
    when Array then argument.map { |item| filter(item) }
    else argument
    end
  end

  private

  def args_info(job)
    return super unless job.class.log_arguments?

    super(job.dup.tap { |copy| copy.arguments = ActiveJobArgumentFilter.filter(job.arguments) })
  end
end

ActiveSupport.on_load(:active_job) do
  ActiveJob::LogSubscriber.prepend(ActiveJobArgumentFilter)
  ActiveJob::StructuredEventSubscriber.prepend(ActiveJobArgumentFilter::StructuredEvents)
end
