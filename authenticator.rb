database = [
  {username: "iurisevero", password: "123123123"},
  {username: "iurisevero2", password: "123123123123"},
  {username: "iurisevero3", password: "123123"},
  {username: "iurisevero4", password: "1231231234"},
]

def check_login(login, database)
  database.find do |account|
    account[:username] == login[:username] &&
      account[:password] == login[:password]
  end
end

def get_login
  print "Username: "
  username = gets.chomp
  print "Password: "
  password = gets.chomp

  return {username: username, password: password}
end

def quit?
  puts
  puts "Press 'n' to quit or any other key to continue"
  input = gets.chomp.downcase

  return input == 'n'
end

puts "Welcome to the authenticator"
28.times { print "-" }
puts

puts "This program will take input from the user and compare password"
puts "If password is correct, you will get back the user object"

counter = 0

while counter < 3 
  login = get_login
  account = check_login(login, database)
  if account.nil?
    puts "Credentials were not correct"
  else 
    puts "Login completed successfully #{account}"
    break
  end

  break if quit? 
  counter += 1
end

puts "You have exceeded the number of attempts" if counter == 3
puts "Finishing program..."
