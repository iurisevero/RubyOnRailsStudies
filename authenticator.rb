$database = [
  {username: "iurisevero", password: "123123123"},
  {username: "iurisevero2", password: "123123123123"},
  {username: "iurisevero3", password: "123123"},
  {username: "iurisevero4", password: "1231231234"},
]

def check_login(username, password)
  $database.each do | account |
    if account[:username] == username && account[:password] == password
      return account
    end
  end

  return nil
end

def get_login
  print "Username: "
  username = gets.chomp
  print "Passworkd: "
  password = gets.chomp

  return {username: username, password: password}
end

def finish?
  puts "Press 'n' to quit or any other key to continue: "
  input = gets.chomp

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
  account = check_login(login[:username], login[:password])
  if account.nil?
    puts "Credentials were not correct"
  else 
    puts "Login completed successfully #{account}"
    break
  end

  if finish? 
    break
  end
  counter += 1
end

puts "Finishing program..."
