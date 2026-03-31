dial_book = {
  "newyork" => "212",
  "newbrunswick" => "732",
  "edison" => "908",
  "plainsboro" => "609",
  "sanfrancisco" => "301",
  "miami" => "305",
  "paloalto" => "650",
  "evanston" => "847",
  "orlando" => "407",
  "lancaster" => "717"
}
 
# Get city names from the hash
def get_city_names(somehash)
  somehash.keys.map { |string| string.capitalize }
end
 
# Get area code based on given hash and key
def get_area_code(somehash, key)
  return somehash[key] if somehash.key?(key)
end
 
# Execution flow
loop do
  puts "Do you want to lookup an area code based on a city name? (Y/N)"
  input = gets.chomp.downcase
  break if input != 'y'
  puts

  puts "Which city do you want the area code for?"
  puts get_city_names(dial_book)
  puts
  print "Enter your selection: "
  selected_city = gets.chomp.downcase 
  
  area_code = get_area_code(dial_book, selected_city)
  if area_code.nil?
    puts "City not mapped in the options..."
  else
    puts "The area code for #{selected_city.capitalize} is #{area_code}"
  end
  puts
end