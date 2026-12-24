# What a conversation payload shows from the conversation's messages.
class Conversations::MessageSummary
  def initialize(conversation)
    @conversation = conversation
  end

  # Both rules live on Conversation. MessageSummaryQuery repeats them for a whole page of conversations.
  def last_message
    @conversation.dashboard_seed_message
  end

  def last_non_activity_message
    @conversation.last_non_activity_message
  end

  def unread_count
    @conversation.unread_incoming_messages.count
  end
end
