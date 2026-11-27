#!/usr/bin/env ruby
# frozen_string_literal: true

# One-off converter: Jekyll (Minimal Mistakes) posts/pages -> Hugo (Blowfish).
#
#   ruby tools/jekyll2hugo.rb ../luispuerto-net-jekyll .
#
# - Front matter is mapped to Hugo/Blowfish keys.
# - {% include figure|video|gallery %} become Blowfish/Hugo shortcodes.
# - kramdown block IALs ({: .x}) become Goldmark block attributes ({.x}).
# - kramdown span IALs (**x**{: .y}) become inline HTML.
# Anything it cannot convert is reported on stderr.

require 'yaml'
require 'date'
require 'time'
require 'fileutils'

SRC = File.expand_path(ARGV[0] || '../luispuerto-net-jekyll')
DST = File.expand_path(ARGV[1] || '.')

$warnings = []
def warn_for(file, msg) = $warnings << "#{File.basename(file)}: #{msg}"

def split_front_matter(text)
  m = text.match(/\A---\s*\n(.*?)\n---\s*\n(.*)\z/m) or raise 'no front matter'
  fm = YAML.safe_load(m[1], permitted_classes: [Date, Time], aliases: true) || {}
  [fm, m[2]]
end

def to_utc_iso(value)
  t = case value
      when Time then value
      when Date then Time.utc(value.year, value.month, value.day)
      else Time.parse(value.to_s.strip + (value.to_s =~ /[+-]\d\d:?\d\d\s*$|Z$/ ? '' : ' UTC'))
      end
  t.utc.strftime('%Y-%m-%dT%H:%M:%SZ')
end

# Asset paths: strip the leading slash so they resolve through Hugo's asset
# pipeline (static/assets/images is mounted at assets/assets/images).
def asset_path(path)
  return nil if path.nil? || path.to_s.strip.empty?
  p = path.to_s.strip
  p =~ %r{\Ahttps?://} ? p : p.sub(%r{\A/}, '')
end

# key="value" pairs from a Liquid include or kramdown IAL
def parse_kv(str)
  str.scan(/([\w-]+)=(?:"((?:[^"\\]|\\.)*)"|'([^']*)')/).to_h { |k, a, b| [k, a || b] }
end

# kramdown IAL "{: .a .b style="x" #id}" -> [classes, other attrs string]
def parse_ial(ial)
  inner = ial.sub(/\A\{:\s*/, '').sub(/\s*\}\z/, '')
  bare = inner.gsub(/"[^"]*"|'[^']*'/, '') # ignore ".x"/"#x" inside quoted values (e.g. colours)
  classes = bare.scan(/(?<![\w"'])\.([\w-]+)/).flatten
  id = bare[/(?<![\w"'])#([\w-]+)/, 1]
  kv = parse_kv(inner)
  [classes, id, kv]
end

def shortcode_arg(value)
  v = value.to_s
  return "`#{v}`" unless v.include?('`')
  %("#{v.gsub('"', '\"')}")
end

def figure_shortcode(attrs, ial, file)
  src = asset_path(attrs['image_path'])
  alt = attrs['alt'] || attrs['atl'] || ''
  caption = attrs['caption']
  args = ["src=#{shortcode_arg(src)}", "alt=#{shortcode_arg(alt)}"]
  args << "caption=#{shortcode_arg(caption)}" if caption && !caption.empty?
  args << "href=#{shortcode_arg(attrs['url'])}" if attrs['url']
  if ial
    classes, _id, kv = parse_ial(ial)
    args << "figureClass=#{shortcode_arg(classes.join(' '))}" unless classes.empty?
    args << "style=#{shortcode_arg(kv['style'])}" if kv['style']
  end
  (attrs.keys - %w[image_path alt atl caption url]).each { |k| warn_for(file, "figure: ignored attr #{k}") }
  "{{< figure #{args.join(' ')} >}}"
end

def video_shortcode(attrs, file)
  case attrs['provider']
  when 'youtube' then "{{< youtube #{attrs['id']} >}}"
  when 'vimeo' then "{{< vimeo #{attrs['id']} >}}"
  else
    warn_for(file, "video: unknown provider #{attrs['provider']}")
    "<!-- TODO video #{attrs.inspect} -->"
  end
end

def gallery_shortcode(items, attrs, file)
  unless items.is_a?(Array) && !items.empty?
    warn_for(file, 'gallery include without gallery front matter')
    return ''
  end
  cls = items.size >= 3 ? 'grid-w33' : 'grid-w50'
  imgs = items.map do |it|
    src = asset_path(it['image_path'] || it['url'])
    alt = (it['alt'] || it['title'] || '').gsub('"', '&quot;')
    %(  <img src="#{src}" class="#{cls}" alt="#{alt}" />)
  end
  out = "{{< gallery >}}\n#{imgs.join("\n")}\n{{< /gallery >}}"
  cap = attrs['caption'].to_s.strip
  out += "\n\n#{cap}\n{.gallery-caption}" unless cap.empty?
  out
end

# Span IAL: the markdown span immediately before "{: ...}"
SPAN_RE = /
  (?<span>
    \*\*\*(?:(?!\*\*\*).)+?\*\*\*      |  # ***bold-italic***
    \*\*(?:(?!\*\*).)+?\*\*            |  # **bold**
    __(?:(?!__).)+?__                  |
    \*[^*\s][^*]*?\*                   |  # *em*
    _[^_\s][^_]*?_                     |
    `[^`]+`                            |
    \[(?:[^\[\]]|\[[^\]]*\])*\]\([^)\s]*\)  |  # [text](url)
    \[[^\]]*\]\[[^\]]*\]               |  # [text][ref]
    \[[^\]]+\]                         |  # [ref]
    <[^>]+>                               # autolink <https:...>
  )
  (?<ial>\{:[^}]*\})
/x

def html_attrs(classes, id, kv)
  parts = []
  parts << %(id="#{id}") if id
  parts << %(class="#{classes.join(' ')}") unless classes.empty?
  kv.each { |k, v| parts << %(#{k}="#{v}") }
  parts.join(' ')
end

def convert_span_ials(line, file)
  line = line.gsub(SPAN_RE) do
    span = Regexp.last_match[:span]
    classes, id, kv = parse_ial(Regexp.last_match[:ial])
    attrs = html_attrs(classes, id, kv)
    if (m = span.match(/\A\[((?:[^\[\]]|\[[^\]]*\])*)\]\(([^)\s]*)\)\z/))
      %(<a href="#{m[2]}" #{attrs}>#{m[1]}</a>)
    elsif (m = span.match(/\A<(https?:[^>]+)>\z/))
      %(<a href="#{m[1]}" #{attrs}>#{m[1]}</a>)
    else
      %(<span #{attrs}>#{span}</span>)
    end
  end
  if line =~ /\S\{:[^}]*\}/
    warn_for(file, "unconverted span IAL dropped: #{line.strip[0, 100]}")
    line = line.gsub(/\{:[^}]*\}/, '')
  end
  line
end

def convert_body(body, fm, file)
  lines = body.gsub("\r\n", "\n").split("\n", -1)
  out = []
  in_fence = false

  lines.each do |line|
    # Liquid {% raw %} escapes were invisible in Jekyll, even inside code fences
    if line =~ /\{%-?\s*(raw|endraw)\s*-?%\}/
      line = line.gsub(/\{%-?\s*(raw|endraw)\s*-?%\}/, '')
      next if line.strip.empty?
    end
    if line =~ /\A\s*(```|~~~)/
      in_fence = !in_fence
      out << line
      next
    end
    if in_fence
      out << line
      next
    end

    line = line.gsub(/\{%-?\s*(raw|endraw)\s*-?%\}/, '')

    # figure (+ optional trailing IAL)
    line = line.gsub(/\{%\s*include\s+figure\s+(.*?)\s*%\}(\{:[^}]*\})?/) do
      figure_shortcode(parse_kv(Regexp.last_match(1)), Regexp.last_match(2), file)
    end
    line = line.gsub(/\{%\s*include\s+video\s+(.*?)\s*%\}/) { video_shortcode(parse_kv(Regexp.last_match(1)), file) }
    line = line.gsub(/\{%\s*include\s+gallery\s*(.*?)\s*%\}/) do
      gallery_shortcode(fm['gallery'], parse_kv(Regexp.last_match(1)), file)
    end
    # Shortcodes must start at column 0 or Goldmark may treat them as code
    line = line.lstrip if line =~ /\A\s+\{\{< (figure|youtube|vimeo|gallery)/

    if line =~ /\{%/
      warn_for(file, "unconverted Liquid: #{line.strip[0, 100]}")
    end

    # kramdown TOC marker
    if line =~ /\A\s*\{:\s*toc\s*\}\s*\z/
      out.pop if out.last =~ /\A\s*[*-]\s+toc\s*\z/
      next
    end

    # block IAL on its own line -> Goldmark block attribute
    if (m = line.match(/\A(\s*(?:>\s*)*)(\{:[^}]*\})\s*\z/))
      classes, id, kv = parse_ial(m[2])
      parts = []
      parts << "##{id}" if id
      parts.concat(classes.map { |c| ".#{c}" })
      kv.each { |k, v| parts << %(#{k}="#{v}") }
      prefix = m[1].include?('>') ? m[1].gsub(/\s+/, '').gsub('>', '> ') : m[1]
      out << "#{prefix}{#{parts.join(' ')}}"
      next
    end

    out << convert_span_ials(line, file)
  end

  out.join("\n").gsub(/\n{4,}/, "\n\n\n").strip + "\n"
end

def build_front_matter(fm, file, kind:, slug: nil, url: nil, file_date: nil)
  h = {}
  h['title'] = fm['title'].to_s
  date = fm['date'] || file_date
  h['date'] = to_utc_iso(date) if date
  h['lastmod'] = to_utc_iso(fm['last_modified_at']) if fm['last_modified_at']
  h['slug'] = slug if slug
  h['url'] = url if url
  if (ex = fm['excerpt']) && kind == :post
    h['summary'] = ex.to_s.strip
  end
  h['categories'] = Array(fm['categories']).map(&:to_s) if fm['categories']
  h['tags'] = Array(fm['tags']).map(&:to_s) if fm['tags']

  header = fm['header'].is_a?(Hash) ? fm['header'] : {}
  feature = header['teaser'] || header['overlay_image'] || header['image'] || fm['image']
  h['featureimage'] = asset_path(feature) if feature
  h['featureimagecaption'] = header['caption'].to_s if header['caption']
  h['showTableOfContents'] = true if fm['toc']
  h['showComments'] = false if fm['comments'] == false
  h['draft'] = true if fm['published'] == false

  (fm.keys - %w[title date last_modified_at excerpt categories tags header image toc toc_label
                toc_icon toc_sticky sticky_toc gallery comments layout permalink author_profile
                classes twitter share related read_time published]).each do |k|
    warn_for(file, "front matter key ignored: #{k}")
  end
  h
end

def write_page(path, fm_hash, body)
  FileUtils.mkdir_p(File.dirname(path))
  File.write(path, "#{fm_hash.to_yaml.sub(/\A---\n/, "---\n")}---\n\n#{body}")
end

# ---- posts -----------------------------------------------------------------
Dir[File.join(SRC, '_posts', '*.md')].sort.each do |file|
  base = File.basename(file, '.md')
  m = base.match(/\A(\d{4})-(\d{2})-(\d{2})-(.+)\z/) or next
  y, mo, d, slug = m.captures
  fm, body = split_front_matter(File.read(file))
  # Slugs are always lowercase (Jekyll kept the filename's case).
  hfm = build_front_matter(fm, file, kind: :post, slug: slug.downcase,
                                     file_date: Date.new(y.to_i, mo.to_i, d.to_i))
  # Jekyll URLs use the filename date, which wins over a front-matter date.
  unless hfm['date'].start_with?("#{y}-#{mo}-#{d}")
    warn_for(file, "front matter date #{hfm['date']} differs from filename; using filename date")
    hfm['date'] = "#{y}-#{mo}-#{d}#{hfm['date'][10..]}"
  end
  write_page(File.join(DST, 'content', 'blog', "#{base}.md"), hfm, convert_body(body, fm, file))
end

# ---- simple pages (archive, 404 and home are hand-written) -----------------
%w[aboutme contact license resume].each do |name|
  file = File.join(SRC, '_pages', "#{name}.md")
  fm, body = split_front_matter(File.read(file))
  hfm = build_front_matter(fm, file, kind: :page)
  hfm['showDate'] = false
  hfm['showReadingTime'] = false
  hfm['showAuthor'] = false
  hfm['showComments'] = false
  hfm['showTableOfContents'] = true if name == 'resume'
  write_page(File.join(DST, 'content', "#{name}.md"), hfm, convert_body(body, fm, file))
end

warn $warnings.join("\n") unless $warnings.empty?
puts "converted posts: #{Dir[File.join(DST, 'content/blog/*.md')].size - (File.exist?(File.join(DST, 'content/blog/_index.md')) ? 1 : 0)}"
