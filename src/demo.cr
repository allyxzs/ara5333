# Command-line demo for ARA 5333 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5333"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5333.summary(lang)
puts Ara5333.privacy_note(lang)
puts
puts "== Ideas =="
Ara5333::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5333.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5333.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5333.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5333::Task.new("venue", true), Ara5333::Task.new("cake")]
guests = [Ara5333::Guest.new("Ana", 1, true), Ara5333::Guest.new("Bob", 1)]
moments = [Ara5333::Moment.new("19:00", "arrival"), Ara5333::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5333.tasks_done(tasks)}/#{tasks.size} (#{Ara5333.progress(Ara5333.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5333.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5333.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5333.budget_share(195.5, guests.size)}"
puts Ara5333.retrospective(moments, lang)
puts Ara5333.welcome("Allyson", lang)
