require 'net/http'
require 'uri'
require 'json'
require 'time'

module Achievemint
  module V1
    class Client

      attr_reader :expires_at, :token_type

      def initialize(client_id, client_secret, url = 'https://achievemint.net:8443', auth_path = '/oauth/token')
        @api_url = url
        @client_id = client_id
        @client_secret = client_secret
        @auth_path = auth_path
        @path_version = '/api/v1'
  
        self.authenticate

      end

      def send_request(path, params, response_obj)
        self.refresh_token
        parsed_url = URI.parse(@api_url)
        Net::HTTP.start(parsed_url.host, parsed_url.port, use_ssl: parsed_url.scheme == 'https') do |http|
          request = Net::HTTP::Post.new("#{@path_version}#{path}")
          request['Content-Type'] = 'application/json'
          request['Accept'] = 'application/json'
          request['Authorization'] = "#{@token_type} #{@token}"
          request.body = params.to_json
          response = http.request(request)
          if ["204"].include? response.code
            return []
          elsif ["404"].include? response.code
            raise ApiError, "Invalid API Path: #{@path_version}#{path}"
          end
          return_data = JSON.parse(response.body)[response_obj]
          if nil == return_data
            return JSON.parse(response.body)
          else
            return return_data
          end
        end
      end
  
      def create_user(name, email)
        self.send_request('/users/create', {
          'name': name,
          'email': email,
        }, 'user')
      end
  
      def get_user(id)
        self.send_request('/users/fetch', {
          'id': id,
        }, 'user')
      end
  
      def get_user_achievements(id)
        self.send_request('/users/achievements', {
          'id': id,
        }, 'achievements')
      end
  
      def get_category_template_versions(category_id)
        self.send_request('/categories/template_versions', {
          'id': category_id
        }, 'template_versions')
      end
  
      def get_collection_template_versions(collection_uuid)
        self.send_request('/collections/template_versions', {
          'uuid': collection_uuid
        }, 'template_versions')
      end
  
      def award_achievement(template_version_id, user_id)
        self.send_request('/achievements/award', {
          'template_version_id': template_version_id,
          'user_id': user_id
        }, 'achievement')
  
      end

      def create_collection(collection_name, parent_id = nil)
        self.send_request('/collections/create', {
          'name': collection_name,
          'parent_id': parent_id
        }, 'collection')
      end
  
  
      private
      attr_accessor :client_id, :client_secret, :api_url, :token
      attr_writer :expires_at, :token_type
  
      def authenticate
        parsed_url = URI.parse(@api_url)
        Net::HTTP.start(parsed_url.host, parsed_url.port, use_ssl: parsed_url.scheme == 'https') do |http|
          request = Net::HTTP::Post.new(@auth_path)
          request['Content-Type'] = 'application/json'
          request['Accept'] = 'application/json'
          body = {
            'grant_type': 'client_credentials',
            'client_id': @client_id,
            'client_secret': @client_secret
          }
          request.body = body.to_json
          response = http.request(request)
          if ["404", "400", "403"].include? response.code
            raise AuthenticationError, "Invalid API URL: #{parsed_url}"
          end
          response_obj = JSON.parse(response.body)
          if response_obj['error']
            error_message = response_obj['error_description'] ? response_obj['error_description'] : "Authentication error occurred"
            raise AuthenticationError, error_message
          end

          @token = response_obj['access_token']
          @expires_at = response_obj['created_at'] + response_obj['expires_in']
          @token_type = response_obj['token_type']
        end
      end
  
      def refresh_token
        if (nil == @expires_at || Time.now.to_i > @expires_at)
          self.authenticate
        end
      end
    end
  end
end
