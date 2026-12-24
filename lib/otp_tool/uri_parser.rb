# frozen_string_literal: true

require 'uri'

module OtpTool
  class UriParser
    def initialize(uri_str)
      @uri_str = uri_str
    end

    def secret
      uri = URI.parse(@uri_str)
      params = URI.decode_www_form(uri.query || '')
      secret = params.assoc('secret')&.last
      if secret.nil? || secret.empty?
        raise "The URI does not contain a 'secret' parameter.\n" \
              'Make sure the URI is quoted so that the shell does not split it at `&`.'
      end

      secret
    rescue URI::InvalidURIError
      raise 'Invalid URI format.'
    end
  end
end
