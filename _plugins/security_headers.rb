# frozen_string_literal: true

require "base64"

# 1. Injects security headers (<meta> tags for Content-Security-Policy,
#    Referrer-Policy, and X-Content-Type-Options) into rendered HTML pages.
# 2. Makes Google Fonts stylesheet non-render-blocking so slow/blocked CDN
#    connections never stall page loading.
# 3. Converts any remaining `mailto:` links emitted by gem includes into
#    Base64-obfuscated `data-email-u` / `data-email-d` attributes so zero
#    plain-text email addresses appear in rendered HTML.
# 4. Injects Navbar Logo + localized brand + EN/中文 language toggle button.
# 5. Injects hreflang alternate link tags for bilingual SEO.
# 6. Localizes core gem chrome strings when active_lang == "zh".
Jekyll::Hooks.register [:pages, :documents], :post_render do |doc|
  next unless doc.output_ext == ".html" && doc.output.include?("<head>")

  site = doc.site
  active_lang = site.respond_to?(:active_lang) && !site.active_lang.to_s.empty? ? site.active_lang.to_s : (site.config["default_lang"] || "en")
  default_lang = site.respond_to?(:default_lang) && !site.default_lang.to_s.empty? ? site.default_lang.to_s : "en"
  languages = site.respond_to?(:languages) && site.languages.is_a?(Array) && !site.languages.empty? ? site.languages : [default_lang]
  base = site.config["baseurl"].to_s.chomp("/")
  site_url = site.config["url"].to_s.chomp("/")

  strings = site.data.dig(active_lang, "strings") || site.data["strings"] || {}
  ui = strings["ui"] || {}

  security_meta = <<~HTML.chomp
    <head>
    <meta http-equiv="Content-Security-Policy" content="default-src 'self'; script-src 'self' 'unsafe-inline' https://cdn.jsdelivr.net; style-src 'self' 'unsafe-inline' https://cdn.jsdelivr.net https://fonts.googleapis.com; font-src 'self' data: https://cdn.jsdelivr.net https://fonts.gstatic.com; img-src 'self' data: https:; connect-src 'self'; frame-ancestors 'none'; base-uri 'self'; form-action 'self' mailto:; object-src 'none'; upgrade-insecure-requests;">
    <meta name="referrer" content="strict-origin-when-cross-origin">
    <meta http-equiv="X-Content-Type-Options" content="nosniff">
  HTML

  output = doc.output.sub("<head>", security_meta)

  # Make Google Fonts async / non-blocking to prevent network timeouts from slowing down page load
  output = output.gsub(
    /<link\s+defer\s+rel="stylesheet"\s+type="text\/css"\s+href="(https:\/\/fonts\.googleapis\.com\/[^"]+)"\s*>/i,
    '<link rel="stylesheet" type="text/css" href="\1" media="print" onload="this.media=\'all\'">'
  )

  # Obfuscate any remaining href="mailto:user@domain" emitted by gem includes
  output = output.gsub(/href=(["'])mailto:([^"'?]+)([^"']*)\1/i) do
    quote = Regexp.last_match(1)
    addr = Regexp.last_match(2)
    parts = addr.split("@", 2)
    if parts.length == 2
      u64 = Base64.strict_encode64(parts[0])
      d64 = Base64.strict_encode64(parts[1])
      "href=#{quote}##{quote} data-email-u=#{quote}#{u64}#{quote} data-email-d=#{quote}#{d64}#{quote}"
    else
      Regexp.last_match(0)
    end
  end

  # Helper to resolve clean normalized route path for current document
  raw_path = (doc.data["permalink"] || doc.url || "/").to_s
  norm_path = raw_path.dup
  languages.each do |l|
    norm_path = norm_path.sub(%r{\A/#{Regexp.escape(l)}(/|\z)}, "/")
  end
  norm_path = "/#{norm_path}" unless norm_path.start_with?("/")
  norm_path = norm_path.sub(%r{/index\.html\z}, "/")
  permalink_lang = doc.data["permalink_lang"].is_a?(Hash) ? doc.data["permalink_lang"] : {}

  route_for = lambda do |target_lang|
    p = (permalink_lang[target_lang] || norm_path).to_s
    p = "/#{p}" unless p.start_with?("/")
    p = p.sub(%r{/index\.html\z}, "/")
    if target_lang == default_lang
      "#{base}#{p}"
    else
      p == "/" ? "#{base}/#{target_lang}/" : "#{base}/#{target_lang}#{p}"
    end
  end

  # 4. Inject Logo + localized brand + EN/中文 language switcher into Navbar on all pages
  if output.include?('id="navbar"')
    logo_src = "#{base}/assets/img/Logo.png"
    logo_alt = active_lang == "zh" ? "YPLab 实验室标志" : "YPLab Logo"
    brand_name = ui["brand_name"] || site.config["first_name"] || "Prof. Lim Yoon Pin"
    logo_img = %Q{<img src="#{logo_src}" alt="#{logo_alt}" class="ylp-navbar-logo">}

    if output.include?('class="navbar-brand')
      output = output.sub(/(<a\s+class="navbar-brand[^>]*>)(?!\s*<img[^>]*class="ylp-navbar-logo)/, "\\1#{logo_img}")
    else
      home_url = base.empty? ? "/" : "#{base}/"
      brand_html = %Q{<a class="navbar-brand title font-weight-lighter" href="#{home_url}">#{logo_img}<span class="font-weight-bold">#{brand_name}</span></a>}
      output = output.sub(/(<nav[^>]*id="navbar"[^>]*>\s*<div class="container">\s*)(<!-- Navbar Toggle -->|<button)/m, "\\1#{brand_html}\n      \\2")
    end

    # Inject clean language toggle button (EN / 中文) at the end of navbar menu list
    if languages.include?("en") && languages.include?("zh") && !output.include?("ylp-lang-toggle")
      target_lang = active_lang == "zh" ? "en" : "zh"
      target_href = route_for.call(target_lang)
      # Use ferh= when linking back to default_lang from a non-default build so polyglot keeps it unprefixed
      href_attr = (active_lang != default_lang && target_lang == default_lang) ? %Q{ferh="#{target_href}"} : %Q{href="#{target_href}"}
      toggle_title = ui["lang_toggle_title"] || (target_lang == "zh" ? "切换到简体中文" : "Switch to English")
      toggle_aria = ui["lang_toggle_aria"] || (target_lang == "zh" ? "Switch language to Simplified Chinese" : "切换至英文")
      en_cls = active_lang == "en" ? "ylp-lang-opt is-active" : "ylp-lang-opt"
      zh_cls = active_lang == "zh" ? "ylp-lang-opt is-active" : "ylp-lang-opt"

      lang_li = <<~HTML.strip
        <li class="nav-item ylp-lang-nav-item"><a class="nav-link ylp-lang-toggle" #{href_attr} title="#{toggle_title}" aria-label="#{toggle_aria}" data-lang-target="#{target_lang}"><span class="#{en_cls}">EN</span><span class="ylp-lang-divider">/</span><span class="#{zh_cls}">中文</span></a></li>
      HTML

      output = output.sub(
        /(<div[^>]*id="navbarNav"[^>]*>[\s\S]*?<ul[^>]*class="[^"]*navbar-nav[^"]*"[^>]*>[\s\S]*?)(<\/ul>)/m,
        "\\1  #{lang_li}\n        \\2"
      )
    end
  end

  # 5. Force fresh favicon links on all pages to immediately bust browser tab caches
  fav_url = "#{base}/assets/img/Logo.png?v=20261103_2"
  fav_tags = %Q{<link rel="shortcut icon" href="#{fav_url}">\n  <link rel="icon" type="image/png" sizes="32x32" href="#{fav_url}">\n  <link rel="icon" type="image/png" sizes="16x16" href="#{fav_url}">\n  <link rel="apple-touch-icon" href="#{fav_url}">}
  output = output.gsub(/<link\s+rel="shortcut icon"[^>]*>/i, "")
  output = output.gsub(/<link\s+rel="icon"[^>]*>/i, "")
  output = output.gsub(/<link\s+rel="apple-touch-icon"[^>]*>/i, "")
  output = output.sub("<head>", "<head>\n  #{fav_tags}")

  # 6. Ensure accurate canonical URL and inject hreflang alternate tags for SEO
  if languages.size > 1 && !site_url.empty?
    canonical_href = "#{site_url}#{route_for.call(active_lang)}"
    canonical_attr = active_lang != default_lang ? "href" : "href"
    output = output.sub(/<link\s+rel="canonical"\s+href="[^"]*"\s*>/i, %Q{<link rel="canonical" #{canonical_attr}="#{canonical_href}">})

    unless output.include?('hreflang="x-default"')
      hreflang_lines = []
      languages.each do |l|
        l_path = route_for.call(l)
        full_url = "#{site_url}#{l_path}"
        attr_name = (active_lang != default_lang && l == default_lang) ? "ferh" : "href"
        hreflang_lines << %Q{<link rel="alternate" hreflang="#{l}" #{attr_name}="#{full_url}">}
      end
      default_full_url = "#{site_url}#{route_for.call(default_lang)}"
      default_attr = active_lang != default_lang ? "ferh" : "href"
      hreflang_lines << %Q{<link rel="alternate" hreflang="x-default" #{default_attr}="#{default_full_url}">}
      output = output.sub("</head>", "  #{hreflang_lines.join("\n  ")}\n  </head>")
    end
  end

  # 7. Localize core gem chrome & interactive search URLs on Simplified Chinese build
  if active_lang == "zh"
    output = output.sub(%r{(<a href="[^"]*?/publications/"[^>]*>)selected publications(</a>)}i, "\\1#{ui['selected_publications'] || '精选论文'}\\2")
    output = output.gsub('placeholder="Type to filter"', %Q{placeholder="#{ui['bib_filter_placeholder'] || '输入关键词筛选论文'}"})
    output = output.gsub('title="Search" aria-label="Open search"', %Q{title="#{ui['search_title'] || '搜索'}" aria-label="#{ui['search_aria'] || '打开搜索'}"})
    output = output.gsub('title="Change theme" aria-label="Change color theme"', %Q{title="#{ui['theme_title'] || '切换主题'}" aria-label="#{ui['theme_aria'] || '切换配色主题'}"})
    output = output.gsub('placeholder="Type to start searching"', %Q{placeholder="#{ui['search_placeholder'] || '输入关键词开始搜索'}"})
    output = output.gsub(/(?:&copy;|©)\s*Copyright\s+/i, "&copy; #{ui['copyright_prefix'] || '版权所有'} ")
    output = output.gsub(%r{(<footer[^>]*>[\s\S]*?)#{Regexp.escape(brand_name)}\s*\.\s*}m, "\\1#{brand_name} · ")
    output = output.gsub("aria-label=\"Toggle navigation\"", "aria-label=\"切换导航菜单\"")
    output = output.gsub(/title="click to view (\d+) more authors?"/, 'title="点击查看其余 \1 位作者"')
    output = output.gsub(/(\d+) more authors?/, '其余 \1 位作者')
    output = output.gsub(">Abs</a>", ">摘要</a>")

    # Keep al_search navigation links inside /zh/ on Simplified Chinese pages
    if output.include?("ninja.data")
      output = output.gsub(%r{window\.location\.href\s*=\s*"(#{Regexp.escape(base)})/(?!zh/|assets/)([^"]*)"}) do
        "window.location.href = \"#{Regexp.last_match(1)}/zh/#{Regexp.last_match(2)}\""
      end
      output = output.gsub('section: "Navigation"', 'section: "页面导航"')
      output = output.gsub('section: "Socials"', 'section: "学术与社交链接"')
      output = output.gsub('section: "Theme"', 'section: "界面主题"')
      output = output.gsub("title: 'Change theme to light'", "title: '切换为浅色主题'")
      output = output.gsub("description: 'Change the theme of the site to Light'", "description: '将网站切换为浅色外观'")
      output = output.gsub("title: 'Change theme to dark'", "title: '切换为深色主题'")
      output = output.gsub("description: 'Change the theme of the site to Dark'", "description: '将网站切换为深色外观'")
      output = output.gsub("title: 'Use system default theme'", "title: '跟随系统主题'")
      output = output.gsub("description: 'Change the theme of the site to System Default'", "description: '自动适配操作系统深浅色主题'")
    end
  end

  doc.output = output
end
