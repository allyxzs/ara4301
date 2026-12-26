# Command-line demo for ARA 4301 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4301"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4301.summary(lang)
puts Ara4301.privacy_note(lang)
puts
puts "== Ideas =="
Ara4301::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4301.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4301.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4301.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4301::Task.new("venue", true), Ara4301::Task.new("cake")]
guests = [Ara4301::Guest.new("Ana", 1, true), Ara4301::Guest.new("Bob", 1)]
moments = [Ara4301::Moment.new("19:00", "arrival"), Ara4301::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4301.tasks_done(tasks)}/#{tasks.size} (#{Ara4301.progress(Ara4301.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4301.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4301.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4301.budget_share(195.5, guests.size)}"
puts Ara4301.retrospective(moments, lang)
puts Ara4301.welcome("Allyson", lang)
