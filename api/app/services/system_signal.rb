# frozen_string_literal: true

require 'openssl'

# Secret token that authenticates infrastructure-sent "[TIME CONTROL:...]" messages
# to the interview model, so a candidate can't forge them by typing a similar string.
#
# It must stay secret, so it is not hardcoded in the repository. Set SYSTEM_SIGNAL_TOKEN
# to choose your own value; otherwise it is derived from secret_key_base, which is
# identical across all processes/dynos of the same deployment.
module SystemSignal
  def self.token
    @token ||= ENV['SYSTEM_SIGNAL_TOKEN'].presence ||
               "SYS-TC-#{OpenSSL::HMAC.hexdigest('SHA256', Rails.application.secret_key_base, 'system-signal-token')[0, 12]}"
  end
end
