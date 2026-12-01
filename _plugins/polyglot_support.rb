# frozen_string_literal: true

# Polyglot compatibility & bilingual runtime integration for thin-starter al-folio:
# 1. Windows MRI Ruby does not support Process.fork; disable parallel_localization
#    automatically when fork is unavailable so _config.yml stays parallel_localization: true
#    for Linux/CI builds while building cleanly on Windows.
# 2. Apply localized site metadata (_data/<lang>/strings.yml -> site_meta) to site.config
#    for each language build pass.

if defined?(Jekyll::Site) && !Process.respond_to?(:fork)
  Jekyll::Site.class_eval do
    alias_method :prepare_before_win_polyglot_patch, :prepare unless method_defined?(:prepare_before_win_polyglot_patch)

    def prepare
      prepare_before_win_polyglot_patch
      @parallel_localization = false
    end
  end
end

Jekyll::Hooks.register :site, :post_read do |site|
  next unless site.respond_to?(:active_lang)

  active_lang = site.active_lang.to_s.empty? ? (site.config["default_lang"] || "en") : site.active_lang.to_s
  site.config["lang"] = active_lang

  strings = site.data.dig(active_lang, "strings") || site.data["strings"]
  if strings.is_a?(Hash) && strings["site_meta"].is_a?(Hash)
    strings["site_meta"].each do |key, val|
      site.config[key] = val
    end
  end
end
