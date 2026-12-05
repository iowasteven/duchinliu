# frozen_string_literal: true

# Lets you write root-relative links (/projects/, /images/a.png) in Markdown or HTML even when the
# site is served from a sub-path such as /duchinliu/. After each page is rendered it prefixes
# site.baseurl onto href / src / poster attributes that start with a single "/".
# Does nothing when baseurl is empty. Links that already start with the baseurl, and
# protocol-relative links ("//cdn.example.com"), are left alone.
Jekyll::Hooks.register [:pages, :documents], :post_render do |item|
  base = item.site.config["baseurl"].to_s.chomp("/")
  next if base.empty?
  next unless item.output_ext == ".html"

  base = "/#{base}" unless base.start_with?("/")
  already = Regexp.escape(base.delete_prefix("/"))
  pattern = %r{\b(href|src|poster)=(["'])/(?!/|#{already}(?:/|["'?#]))}

  item.output = item.output.gsub(pattern) do
    m = Regexp.last_match
    "#{m[1]}=#{m[2]}#{base}/"
  end
end
