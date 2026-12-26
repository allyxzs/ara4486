# Command-line demo for ARA 4486 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4486"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4486.summary(lang)
puts Ara4486.privacy_note(lang)
puts
puts "== Ideas =="
Ara4486::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4486.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4486.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4486.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4486::Task.new("venue", true), Ara4486::Task.new("cake")]
guests = [Ara4486::Guest.new("Ana", 1, true), Ara4486::Guest.new("Bob", 1)]
moments = [Ara4486::Moment.new("19:00", "arrival"), Ara4486::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4486.tasks_done(tasks)}/#{tasks.size} (#{Ara4486.progress(Ara4486.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4486.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4486.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4486.budget_share(195.5, guests.size)}"
puts Ara4486.retrospective(moments, lang)
puts Ara4486.welcome("Allyson", lang)
