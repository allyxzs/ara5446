# Command-line demo for ARA 5446 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5446"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5446.summary(lang)
puts Ara5446.privacy_note(lang)
puts
puts "== Ideas =="
Ara5446::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5446.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5446.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5446.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5446::Task.new("venue", true), Ara5446::Task.new("cake")]
guests = [Ara5446::Guest.new("Ana", 1, true), Ara5446::Guest.new("Bob", 1)]
moments = [Ara5446::Moment.new("19:00", "arrival"), Ara5446::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5446.tasks_done(tasks)}/#{tasks.size} (#{Ara5446.progress(Ara5446.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5446.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5446.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5446.budget_share(195.5, guests.size)}"
puts Ara5446.retrospective(moments, lang)
puts Ara5446.welcome("Allyson", lang)
