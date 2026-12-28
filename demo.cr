# Command-line demo for ARA 5563 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5563"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5563.summary(lang)
puts Ara5563.privacy_note(lang)
puts
puts "== Ideas =="
Ara5563::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5563.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5563.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5563.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5563::Task.new("venue", true), Ara5563::Task.new("cake")]
guests = [Ara5563::Guest.new("Ana", 1, true), Ara5563::Guest.new("Bob", 1)]
moments = [Ara5563::Moment.new("19:00", "arrival"), Ara5563::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5563.tasks_done(tasks)}/#{tasks.size} (#{Ara5563.progress(Ara5563.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5563.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5563.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5563.budget_share(195.5, guests.size)}"
puts Ara5563.retrospective(moments, lang)
puts Ara5563.welcome("Allyson", lang)
