# Jekyll builds for HTTP. Use explicit local files for a double-clickable snapshot.
require "pathname"
require "base64"

Dir.chdir("_preview") do
  # Browsers may block local font loads from a file URL.
  css = Pathname("assets/css/site.css")
  css.write(css.read.gsub(%r{\.\./fonts/[\w-]+\.woff2}) do |path|
    "data:font/woff2;base64,#{Base64.strict_encode64((css.dirname / path).binread)}"
  end)
  Dir.glob("**/*.html").each do |file|
    folder = Pathname(file).dirname
    # Chrome can open a file URL instead of honoring a download attribute.
    html = File.read(file).gsub(%r{href="/(assets/pdf/[\w.-]+\.pdf)" download}) do
      pdf = Pathname(Regexp.last_match(1))
      %(href="data:application/pdf;base64,#{Base64.strict_encode64(pdf.binread)}" download="#{pdf.basename}")
    end
    html = html.gsub(%r{\b(href|src|srcset|data)="/(?!/)([^"#]*)(#[^"]*)?"}) do
      attr, target, fragment = Regexp.last_match.captures
      target += "index.html" if target.empty? || target.end_with?("/")
      local = Pathname(target).relative_path_from(folder)
      %(#{attr}="#{local}#{fragment}")
    end
    File.write(file, html.gsub(/<link rel="preload"[^>]*as="font"[^>]*>/, ""))
  end
end
puts "Open _preview/index.html to browse offline."
