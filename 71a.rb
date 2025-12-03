n = gets.to_i
n.times do
  palabra = gets.chomp
  if palabra.length > 10
      puts "#{palabra[0]}#{palabra.length - 2}#{palabra[-1]}"
  else
    puts palabra
  end
end
