# Command-line demo for ARA 5757 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5757"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5757.summary(lang)
puts Ara5757.privacy_note(lang)
puts
puts "== Ideas =="
Ara5757::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5757.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5757.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5757.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5757::Task.new("venue", true), Ara5757::Task.new("cake")]
guests = [Ara5757::Guest.new("Ana", 1, true), Ara5757::Guest.new("Bob", 1)]
moments = [Ara5757::Moment.new("19:00", "arrival"), Ara5757::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5757.tasks_done(tasks)}/#{tasks.size} (#{Ara5757.progress(Ara5757.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5757.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5757.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5757.budget_share(195.5, guests.size)}"
puts Ara5757.retrospective(moments, lang)
puts Ara5757.welcome("Allyson", lang)
