# Command-line demo for ARA 4342 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4342"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4342.summary(lang)
puts Ara4342.privacy_note(lang)
puts
puts "== Ideas =="
Ara4342::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4342.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4342.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4342.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4342::Task.new("venue", true), Ara4342::Task.new("cake")]
guests = [Ara4342::Guest.new("Ana", 1, true), Ara4342::Guest.new("Bob", 1)]
moments = [Ara4342::Moment.new("19:00", "arrival"), Ara4342::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4342.tasks_done(tasks)}/#{tasks.size} (#{Ara4342.progress(Ara4342.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4342.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4342.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4342.budget_share(195.5, guests.size)}"
puts Ara4342.retrospective(moments, lang)
puts Ara4342.welcome("Allyson", lang)
