#!/usr/bin/env ruby

require 'yaml'
require 'optparse'

def get_key_value_at_line(file, line_number)
  key_prefix_stack = []

  File.readlines(file).each_with_index do |line, idx|
    # Skip the root language key (en:, es:, etc)
    next if line =~ /^[a-z]{2}:\s*$/

    next unless line =~ /^[-|+]?(\s*)([a-z_][a-z0-9_]*):(.*)$/i

    indent_level = Regexp.last_match(1).length / 2
    current_key = Regexp.last_match(2)
    value = Regexp.last_match(3)

    # Adjust stack to current indent level
    key_prefix_stack = key_prefix_stack[0...indent_level - 1]

    if idx == line_number - 1
      return [(key_prefix_stack + [current_key]).join('.'), value]
    end

    key_has_children = value.strip.empty? || value.strip == '|' || value.strip == '>'
    key_prefix_stack << current_key if key_has_children
  end
  [nil, nil]
end

OPTIONS = {
  base_locale_file: 'config/locales/en.yml'
}

OptionParser.new do |opt|
  opt.banner = "Usage: i18n-keysearch [line number]"

  opt.on(
    '-b,
    --base-locale BASELOCALE',
    'Use different base locale. (default is config/locales/en.yml)'
  ) do |b|
    OPTIONS[:base_locale_file] = b
  end
end.parse!

begin
  if ARGV.empty?
    puts "Usage: i18n-keysearch [line number]"
    exit 0
  end

  line_number = ARGV[0].to_i
  key, value = get_key_value_at_line(OPTIONS[:base_locale_file], line_number)

  if key.nil?
    puts "\nNo key found at #{OPTIONS[:base_locale_file]}##{line_number}."
    exit 0
  end

  puts "Line ##{line_number}\nKey: \"#{key}\"\nValue: #{value}"
  exit 1
end
