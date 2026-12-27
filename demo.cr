# Command-line demo for ARA 5322 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5322"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5322.summary(lang)
puts Ara5322.privacy_note(lang)
puts
puts "== Ideas =="
Ara5322::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5322.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5322.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5322.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5322::Task.new("venue", true), Ara5322::Task.new("cake")]
guests = [Ara5322::Guest.new("Ana", 1, true), Ara5322::Guest.new("Bob", 1)]
moments = [Ara5322::Moment.new("19:00", "arrival"), Ara5322::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5322.tasks_done(tasks)}/#{tasks.size} (#{Ara5322.progress(Ara5322.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5322.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5322.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5322.budget_share(195.5, guests.size)}"
puts Ara5322.retrospective(moments, lang)
puts Ara5322.welcome("Allyson", lang)
