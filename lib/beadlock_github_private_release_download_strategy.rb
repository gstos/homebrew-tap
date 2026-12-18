# typed: false
# frozen_string_literal: true

require "fileutils"
require "json"
require "net/http"
require "uri"

# Downloads Beadlock/Beads GitHub release assets from either public or private
# repositories. When HOMEBREW_GITHUB_API_TOKEN is set, it resolves the release
# asset via the GitHub Releases API and streams the asset without passing the
# token in URLs, CLI arguments, or logs. When unset or empty, it delegates to
# Homebrew's standard CurlDownloadStrategy.
class BeadlockGitHubPrivateReleaseDownloadStrategy < CurlDownloadStrategy
  GITHUB_RELEASE_URL_PATTERN = %r{\Ahttps://github\.com/([^/]+)/([^/]+)/releases/download/([^/]+)/([^/]+)\z}
  MAX_REDIRECTS = 5

  def initialize(url, name, version, **meta)
    super
    @github_token = ENV.fetch("HOMEBREW_GITHUB_API_TOKEN", "").strip
  end

  def fetch(timeout: nil, **options)
    return super if @github_token.empty?

    match = GITHUB_RELEASE_URL_PATTERN.match(@url.to_s)
    return super unless match

    if cached_location.exist?
      puts "Already downloaded: #{cached_location}"
      ensure_symlink
      return cached_location
    end

    owner, repo, tag, filename = match.captures
    asset_url = resolve_release_asset_url(owner, repo, tag, filename, timeout: timeout)

    ohai "Downloading #{@url}" if respond_to?(:ohai, true)
    FileUtils.mkdir_p(cached_location.dirname)
    FileUtils.mkdir_p(temporary_path.dirname)
    download_asset(asset_url, temporary_path, timeout: timeout)
    FileUtils.mv(temporary_path, cached_location)
    ensure_symlink
    cached_location
  end

  private

  def resolve_release_asset_url(owner, repo, tag, filename, timeout:)
    api_uri = URI("https://api.github.com/repos/#{owner}/#{repo}/releases/tags/#{tag}")
    headers = {
      "Accept"               => "application/vnd.github+json",
      "Authorization"        => "Bearer #{@github_token}",
      "X-GitHub-Api-Version" => "2022-11-28",
      "User-Agent"           => "beadlock-homebrew-tap",
    }

    response = perform_get(api_uri, headers: headers, timeout: timeout)
    unless response.is_a?(Net::HTTPSuccess)
      raise "GitHub API request failed for #{owner}/#{repo}@#{tag} (HTTP #{response.code})"
    end

    release = JSON.parse(response.body)
    assets = release.fetch("assets", [])
    asset = assets.find { |item| item["name"] == filename }
    raise "Release asset #{filename} not found in #{owner}/#{repo}@#{tag}" if asset.nil?

    asset_id = asset["id"].to_s
    raise "Invalid release asset ID for #{filename}" unless asset_id.match?(/\A[0-9]+\z/)

    "https://api.github.com/repos/#{owner}/#{repo}/releases/assets/#{asset_id}"
  end

  def download_asset(asset_url, destination, timeout:)
    current_uri = URI(asset_url)
    headers = {
      "Accept"               => "application/octet-stream",
      "Authorization"        => "Bearer #{@github_token}",
      "X-GitHub-Api-Version" => "2022-11-28",
      "User-Agent"           => "beadlock-homebrew-tap",
    }

    redirects = 0
    loop do
      http = build_http(current_uri, timeout: timeout)
      request = Net::HTTP::Get.new(current_uri.request_uri)
      headers.each { |k, v| request[k] = v }

      http.request(request) do |response|
        if response.is_a?(Net::HTTPRedirection)
          redirects += 1
          raise "Too many redirects while downloading #{asset_url}" if redirects > MAX_REDIRECTS

          location = response["location"]
          raise "Redirect response missing Location header" if location.nil? || location.empty?

          next_uri = URI.join(current_uri.to_s, location)
          headers = { "User-Agent" => "beadlock-homebrew-tap" } unless next_uri.host == current_uri.host
          current_uri = next_uri
          next
        end

        unless response.is_a?(Net::HTTPSuccess)
          raise "Failed to download release asset (HTTP #{response.code})"
        end

        File.open(destination, "wb") do |file|
          response.read_body { |chunk| file.write(chunk) }
        end
        return
      end
    end
  rescue StandardError
    FileUtils.rm_f(destination)
    raise
  end

  def perform_get(uri, headers:, timeout:)
    http = build_http(uri, timeout: timeout)
    request = Net::HTTP::Get.new(uri.request_uri)
    headers.each { |k, v| request[k] = v }
    http.request(request)
  end

  def build_http(uri, timeout:)
    raise "Refusing non-HTTPS URI #{uri}" unless uri.scheme == "https"

    http = Net::HTTP.new(uri.host, uri.port)
    http.use_ssl = true
    if timeout
      http.open_timeout = timeout
      http.read_timeout = timeout
    end
    http
  end

  def ensure_symlink
    return unless respond_to?(:symlink_location)
    return if symlink_location.nil? || symlink_location == cached_location

    FileUtils.mkdir_p(symlink_location.dirname)
    FileUtils.ln_sf(cached_location.relative_path_from(symlink_location.dirname), symlink_location)
  end
end
