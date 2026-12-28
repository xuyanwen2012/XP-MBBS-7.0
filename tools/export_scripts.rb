# frozen_string_literal: true

# Writes the battle system's scripts from Data/Scripts.rxdata to scripts/ as text.
#
#   ruby tools/export_scripts.rb          write scripts/
#   ruby tools/export_scripts.rb --check  fail if scripts/ and the game differ
#
# The game runs Data/Scripts.rxdata only. Edit the scripts in RPG Maker XP, then
# run this again. Scripts by other people are left out: see THIRD-PARTY.md.

require 'zlib'

ROOT = File.expand_path('..', __dir__)
ARCHIVE = File.join(ROOT, 'Data', 'Scripts.rxdata')
OUTPUT = File.join(ROOT, 'scripts')

# Folder => positions in the script list, counted from 0.
GROUPS = {
  'battle' => [108, *152..156, *158..160, *162..166, 168, *170..174, *290..293],
  'army' => [*138..140, *235..240, 242],
  'soldiers' => [191, *192..231],
  'states' => [*244..259],
  'equipment' => [*260..270, *273..275],
  'maps' => [189],
  'custom-battle' => [*381..382, *385..387, *389..395]
}.freeze

# Many titles in the archive have lost their Chinese characters and hold "?"
# instead, so a data script is called after the soldier, army or state it defines.
def file_name(index, title, source)
  name = source[/\A\s*module\s+\w+_data\b/] && source[/^\s*(?:THE_)?NAME\[@?data_id\]\s*=\s*"([^"]+)"/, 1]
  name ||= title.delete('?').gsub(/[^\p{Word}.-]+/, ' ').gsub(/\A[\s_-]+|\s+\z/, '')
  name = source[/^\s*(?:module|class)\s+(\w+)/, 1] if name.empty?
  format('%<index>03d %<name>s.rb', index: index, name: name)
end

def exported
  scripts = Marshal.load(File.binread(ARCHIVE))
  GROUPS.each_with_object({}) do |(folder, positions), files|
    positions.each do |index|
      _id, title, packed = scripts.fetch(index)
      source = Zlib::Inflate.inflate(packed).force_encoding('UTF-8').gsub("\r\n", "\n")
      title = title.dup.force_encoding('UTF-8')
      raise "script #{index} is not UTF-8" unless source.valid_encoding? && title.valid_encoding?

      source += "\n" unless source.end_with?("\n")
      files[File.join(folder, file_name(index, title, source))] = source
    end
  end
end

files = exported
present = Dir.glob('**/*.rb', base: OUTPUT)

if ARGV == ['--check']
  read = ->(path) { File.read(File.join(OUTPUT, path), encoding: 'UTF-8', universal_newline: true) }
  wrong = (files.keys | present).reject do |path|
    files.key?(path) && present.include?(path) && read.call(path) == files[path]
  end
  abort "Out of date, run tools/export_scripts.rb:\n#{wrong.sort.join("\n")}" unless wrong.empty?
  puts "#{files.size} scripts match Data/Scripts.rxdata."
elsif ARGV.empty?
  require 'fileutils'
  (present - files.keys).each { |path| File.delete(File.join(OUTPUT, path)) }
  files.each do |path, source|
    target = File.join(OUTPUT, path)
    FileUtils.mkdir_p(File.dirname(target))
    File.binwrite(target, source)
  end
  puts "Wrote #{files.size} scripts to scripts/."
else
  abort 'Usage: ruby tools/export_scripts.rb [--check]'
end
