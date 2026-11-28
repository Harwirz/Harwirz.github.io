# frozen_string_literal: true

require "cgi"

module Harwirz
  module MathProtection
    CODE_FENCE_RE = /^( {0,3})(`{3,}|~{3,})[^\n]*\n(?:.*?\n)?\1\2[ \t]*(?=\n|\z)/m
    CODE_INLINE_RE = /(`+)(?!`)(.*?)(?<!`)\1(?!`)/m
    MATH_DISPLAY_RE = /(?<!\\)\$\$(.+?)(?<!\\)\$\$/m
    MATH_INLINE_RE = /(?<!\\)(?<!\$)\$(?!\$)(?![ \t\n])((?:\\.|[^$\\\n])+?)(?<![ \t\\])\$(?!\$)(?!\d)/

    def convert(content)
      return super(content) unless content.is_a?(String) && content.include?("$")

      code_tokens = {}
      math_disp_tokens = {}
      math_inline_tokens = {}

      text = content.dup

      # 1. Shield fenced code blocks
      text.gsub!(CODE_FENCE_RE) do |match|
        key = "HARWIRZCODEFENCE#{code_tokens.size}END"
        code_tokens[key] = match
        key
      end

      # 2. Shield inline code spans
      text.gsub!(CODE_INLINE_RE) do |match|
        key = "HARWIRZCODEINLINE#{code_tokens.size}END"
        code_tokens[key] = match
        key
      end

      # 3. Extract display math ($$...$$)
      text.gsub!(MATH_DISPLAY_RE) do |_match|
        raw = Regexp.last_match(1)
        cleaned = raw.gsub(/^[ \t]*>[ \t]?/, "").strip
        key = "HARWIRZMATHDISP#{math_disp_tokens.size}END"
        math_disp_tokens[key] = cleaned
        key
      end

      # 4. Extract inline math ($...$)
      text.gsub!(MATH_INLINE_RE) do |_match|
        raw = Regexp.last_match(1)
        key = "HARWIRZMATHINLINE#{math_inline_tokens.size}END"
        math_inline_tokens[key] = raw
        key
      end

      # 5. Restore code blocks/spans before Kramdown processes Markdown
      code_tokens.each do |key, val|
        text.gsub!(key) { val }
      end

      # 6. Run standard Kramdown GFM conversion
      html = super(text)

      # 7. Restore display math (unwrapping sole-child <p> to avoid <p><div> nesting)
      math_disp_tokens.each do |key, tex|
        escaped = CGI.escapeHTML(tex)
        block_html = %(<div class="math-display">\\[#{escaped}\\]</div>)
        html.gsub!(/<p>\s*#{Regexp.escape(key)}\s*<\/p>/) { block_html }
        html.gsub!(key) { block_html }
      end

      # 8. Restore inline math
      math_inline_tokens.each do |key, tex|
        escaped = CGI.escapeHTML(tex)
        inline_html = %(<span class="math-inline">\\(#{escaped}\\)</span>)
        html.gsub!(key) { inline_html }
      end

      html
    end
  end
end

Jekyll::Converters::Markdown.prepend(Harwirz::MathProtection)
