# Command-line demo for ARA 5604 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5604"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5604.summary(lang)
puts Ara5604.privacy_note(lang)
puts
puts "== Ideas =="
Ara5604::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5604.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5604.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5604.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5604::Task.new("venue", true), Ara5604::Task.new("cake")]
guests = [Ara5604::Guest.new("Ana", 1, true), Ara5604::Guest.new("Bob", 1)]
moments = [Ara5604::Moment.new("19:00", "arrival"), Ara5604::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5604.tasks_done(tasks)}/#{tasks.size} (#{Ara5604.progress(Ara5604.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5604.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5604.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5604.budget_share(195.5, guests.size)}"
puts Ara5604.retrospective(moments, lang)
puts Ara5604.welcome("Allyson", lang)
