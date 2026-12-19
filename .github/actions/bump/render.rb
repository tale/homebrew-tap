# Usage: render.rb REPOSITORY TAG TEMPLATE OUTPUT
#
# Fills {{tag}}, {{version}} and {{sha256 ASSET}} from a published release.
# Checksums come from the release's ASSET.sha256 files, so nothing is
# downloaded and hashed here.
require "open-uri"

repository, tag, template, output = ARGV
abort "usage: render.rb REPOSITORY TAG TEMPLATE OUTPUT" unless output

text = File.read(template)
  .gsub("{{tag}}", tag)
  .gsub("{{version}}", tag.delete_prefix("v"))

text = text.gsub(/\{\{sha256 (\S+)\}\}/) do
  url = "https://github.com/#{repository}/releases/download/#{tag}/#{$1}.sha256"
  sha = URI.open(url, &:read).split.first

  # A missing or mangled checksum means a half-published release.
  abort "#{url} has no valid checksum" unless sha&.match?(/\A\h{64}\z/)
  sha
end

abort "#{template} has unfilled placeholders" if text.include?("{{")
File.write(output, text)
