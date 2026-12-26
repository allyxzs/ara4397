# Command-line demo for ARA 4397 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4397"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4397.summary(lang)
puts Ara4397.privacy_note(lang)
puts
puts "== Ideas =="
Ara4397::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4397.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4397.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4397.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4397::Task.new("venue", true), Ara4397::Task.new("cake")]
guests = [Ara4397::Guest.new("Ana", 1, true), Ara4397::Guest.new("Bob", 1)]
moments = [Ara4397::Moment.new("19:00", "arrival"), Ara4397::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4397.tasks_done(tasks)}/#{tasks.size} (#{Ara4397.progress(Ara4397.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4397.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4397.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4397.budget_share(195.5, guests.size)}"
puts Ara4397.retrospective(moments, lang)
puts Ara4397.welcome("Allyson", lang)
