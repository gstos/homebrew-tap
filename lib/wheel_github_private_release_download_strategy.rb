# frozen_string_literal: true

require "download_strategy"
require "json"
require "net/http"
require "uri"

# Custom CurlDownloadStrategy that supports both public and private GitHub
# releases via HOMEBREW_GITHUB_API_TOKEN without leaking credentials on redirects.
class WheelGitHubPrivateReleaseDownloadStrategy < CurlDownloadStrategy
  def initialize(url, name, version, **meta)
    super
    parse_url_pattern
    set_github_token
  end

  def resolve_url_basename_time_file_size(url, timeout: nil)
    if @github_token && !@github_token.empty?
      return [asset_url, @filename, nil, nil, false]
    end
    super
  end

  private

  def parse_url_pattern
    match = %r{^https://github\.com/([^/]+)/([^/]+)/releases/download/([^/]+)/(.+)$}.match(@url)
    raise CurlDownloadStrategyError, "Invalid GitHub release URL: #{@url}" unless match

    @owner, @repo, @tag, @filename = match.captures
  end

  def set_github_token
    @github_token = ENV["HOMEBREW_GITHUB_API_TOKEN"]
  end

  def _fetch(url:, resolved_url:, timeout:)
    if @github_token && !@github_token.empty?
      curl_download(
        asset_url,
        "--header", "Accept: application/octet-stream",
        "--header", "Authorization: Bearer #{@github_token}",
        "--location",
        to: temporary_path,
        timeout: timeout,
      )
    else
      super
    end
  end

  def asset_url
    @asset_url ||= begin
      api_uri = URI("https://api.github.com/repos/#{@owner}/#{@repo}/releases/tags/#{@tag}")
      req = Net::HTTP::Get.new(api_uri)
      req["Accept"] = "application/vnd.github+json"
      req["Authorization"] = "Bearer #{@github_token}"
      req["User-Agent"] = "Homebrew-wheel"

      res = Net::HTTP.start(api_uri.hostname, api_uri.port, use_ssl: true) { |http| http.request(req) }
      raise CurlDownloadStrategyError, "GitHub API error (#{res.code}) fetching #{@tag}" unless res.is_a?(Net::HTTPSuccess)

      release = JSON.parse(res.body)
      asset = (release["assets"] || []).find { |a| a["name"] == @filename }
      raise CurlDownloadStrategyError, "Release asset #{@filename} not found in #{@tag}" unless asset

      "https://api.github.com/repos/#{@owner}/#{@repo}/releases/assets/#{asset["id"]}"
    end
  end
end
