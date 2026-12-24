# Command-line demo for ARA 4054 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4054"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4054.summary(lang)
puts Ara4054.privacy_note(lang)
puts
puts "== Ideas =="
Ara4054::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4054.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4054.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4054.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4054::Task.new("venue", true), Ara4054::Task.new("cake")]
guests = [Ara4054::Guest.new("Ana", 1, true), Ara4054::Guest.new("Bob", 1)]
moments = [Ara4054::Moment.new("19:00", "arrival"), Ara4054::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4054.tasks_done(tasks)}/#{tasks.size} (#{Ara4054.progress(Ara4054.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4054.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4054.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4054.budget_share(195.5, guests.size)}"
puts Ara4054.retrospective(moments, lang)
puts Ara4054.welcome("Allyson", lang)
