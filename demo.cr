# Command-line demo for ARA 5213 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5213"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5213.summary(lang)
puts Ara5213.privacy_note(lang)
puts
puts "== Ideas =="
Ara5213::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5213.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5213.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5213.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5213::Task.new("venue", true), Ara5213::Task.new("cake")]
guests = [Ara5213::Guest.new("Ana", 1, true), Ara5213::Guest.new("Bob", 1)]
moments = [Ara5213::Moment.new("19:00", "arrival"), Ara5213::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5213.tasks_done(tasks)}/#{tasks.size} (#{Ara5213.progress(Ara5213.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5213.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5213.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5213.budget_share(195.5, guests.size)}"
puts Ara5213.retrospective(moments, lang)
puts Ara5213.welcome("Allyson", lang)
