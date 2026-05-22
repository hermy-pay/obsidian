## Printing
printing can be done via 
```ruby
print "Hello"
puts "World"
%/
wow
/ #Multiline

puts <<Keyword
bla bla
Keyword
```
First one don't retunr to line while `puts` does

### String Interpolation

```ruby
puts "Hello, #{name}!"
puts 'Hello, #{name}!' #Does not work
puts "Hello" +name +"!"
```

### String Manipulation

```ruby
text.uppercase
text.downcase
text.capitalize
text.reverse
text.length
```

```ruby
text[3,2]
text.include? 'hi'
text.gsub("a","u") #Global substitution of objects
text.sub("a","u") #First element
```

# Operators

## Comparison
```ruby
=begin
Comparison Operators:
	> greater than
    < less than
    >= greater than or equal to
	<= less than or equal to
	== equal to
	!= not equal to
=end
```

## Combined Comparison

```ruby
a <=> b
# Returns 0 if a==b, 1 a>b and -1 if a<b
```
## Boolean Operators

```ruby
# && and
# || or
# ! not

```
## Bang operator
```ruby
# you can use (!) to modify the original
puts "new string"+text2.upcase!

def modify_in_place!(num)
	num[0]*=2
end

```

## Predicate
```ruby
"Loick".include?("a")
7.odd?

def young?(age)
	age<=18
end
```
# Types

Interger 
Boolean
String
Float/Decimal

## Casting
You can cast towards another type using 
```ruby
1.to_i # Interger
1.to_f # Float
1.to_s # String
1.to_a # Array
1.to_r # Rationnal
1.to_c # Complex
```

## Array

```ruby
array = Array.new(5,"word")
array =[0,1,1.2,"Two"]
array.size==array.length
array[-1] # "Two"
array[1..3] #Include both extremities
array[1...3] #Exclude last
```

```ruby
array.push("Wow")
array.pop # Removes and return last element
array.reverse
array.sort

#You can push via
array << "wow"
```

## Symbols

```ruby
:hello
```
## Hash

```ruby
dict={"one"=>1,"two"=>2,"three"=>3}
hash=Hash.new(0)
hash["key"]="secret"
hash[1]="one"
hash[:language]="French"
```

## Set

```ruby
# Only unique values
set=Set[1,2]

```

Default value is returned when key is not found

```ruby
hash.each do |key,value|
	puts "#{key} : #{value}"
end
```

```ruby

hash.fetch("hello")
hash.keys 
hash.length

hash.merge(dict)

```
# Math
```ruby
a= -7.66.4
a.abs()
a.round()
a.floor()
a.ceil()
```

# Input
```ruby
 name=gets # This will get the input and go to next line
 name=gets.chomp #Cutoff next line
```

# Conditionals

```ruby
if a < b
	puts "a is less than b!"
elsif a > b
	puts "a is greater than b!"
else
	puts "a is equal to b!"
end
```

```ruby
unless today=now #Works like if not
	puts something
end
```

```ruby
puts (5==6) ? "equals": "not equal"
```

```ruby
puts "equals" if (5==6)
puts "not equal" unless (5==6)
```

```ruby
name=nil
name ||="not nil anymore" #Assign only if nil
```

## Switch case

```ruby
age = 30
case age
	when 0..18
		puts "Study"
	when 18..60
		puts "Job"
	when 60..100
		puts "Retire"
	else
		puts "Dead"
end
```

```ruby
puts "Hello there!"
greeting = gets. chomp
case greeting
	when "English" then puts "Hello!"
	when "French" then puts "Bonjour!"
	when "German" then puts "Guten Tag ! "
	when "Finnish" then puts "Haloo!"
	else puts "I don't know that language!"
end
```

# Loops
```ruby
for index in array
	puts "wow"
end

for index in 0..5
	puts "wow"
end

5.times do |index|
	print "#{index}"
end
```

```ruby
i=1
while i<5 do
	puts "Index #{i}"
	i +=1
end

loop do
	puts "Index #{i}"
	i+=1
	if i==5
		break
	end
end

# You can use next to jump to next iteration

until i==5 do
	puts "Index #{i}"
	i+=1
end

"A".upto("Z"){|item| print "#{item}"}
5.downto(1){|item| print "#{item}"}
```

# Functions 

```ruby
def hello
	puts "wow"
end
hello #or hello()

def hi
	return "hi"
end

def heya(name)
	"Heya #{name}" #Implicit return
end

#Keywords
def meth(one:1,two:"two")
	[one,two]
end
```

```ruby
def many (*args)
	return args.count
end
```

## Block
```ruby
1.times do 
	puts wow
end

1.times {puts wow}

[1,2,3].each do |index|
	puts index
end
result=[1,2,3].select do |number|
	number.odd?
end
```

## Yield

```ruby
def greet
	puts "Hi"
	yield # Will create an error if no code block is given
	puts "Goodbye"
end

greet do
	puts "How are you ?"
end

def better_greet
	pust "Hi"
	yield if block_given?
	puts "Gooodbye"
end

def arg(name)
	yield ("Ross")
	puts "meets"
	yield (name)
end

arg("Joey") {|n| puts "The guy named#{n}"}
```

## Procs
Savable blocks 

```ruby
multiple=Proc.new do |n|
	n%5==0
end
print (1..100).to_a.select(&multiple) #Must use &

is_even = Proc.new {|num| num.even?}

hello = Proc.new {puts "hello"}
hello.call

is_even.call(1,2) #Only verifies the first argument

nums=[1,2,3]
strings = nums.map(&:to_s)

```

## Lambda
Procs but strictier

```ruby
lambda_obj= ->(x) {puts x}

lambda_obj.call(1)
lambda_obj.call(1,2) #Generates an error

#also returning from lambda does not cascade to return in higher  levels
```
# Sort

```ruby
movies = ["Inception","Dunkirk","Oppenheimer"]
movies.sort!{|first,second| first <=> second}
```

# Respond

```ruby
age=30
puts age.respond_to?(:next) #False because next can't be used on age

#Works on class too
```

# Exceptions

```ruby
begin
	a=100/0
rescue ZeroDivisionError
	puts "Error"
end

```

# Classes

`.class` can check an object class

```ruby
class Calculator
	def sum(a,b)
		a + b
	end
end

class Person
	$global_variable="human" #Global variable
	@@people_count =0 #Class variable
	def initialize(name)
		@name =name  #instance variable
	end
	def greet
		puts "Welcome #{@name}"
	end
	#Getter
	def name
		@name
	end
	def self.number_of_instances
		@@people_count
	end
end

person=Person.new("Paul").instance_variables # Return all instances
```
 Local is limited to method
 Instance is limited to one instance
 Class only accessible using a class
 Global  is for any element

## Inheritance

```ruby

class Animal
	def speak
		"make sound"
	end
end

class Dog < Animal
	public #precise private or public (private throws error)
	def speak
		"Woof"
		super # Calls parent version
	end
end
```

## Include and extend

```ruby
# You cannot do multiple inheritances

module Action
	def jump
		@distance =rand(4)+2
		puts @distance
	end
end

class Rabbit < Animal
	include Action #Instance level
	def initialize(name)
		@name =name
	end
end

rabbit= Rabbit.new
rabiit.jump

module Present
	def now
		puts "now"
	end
end

class RightNowHere
	extend Present
end

RightNowHere.now
```

## Attribute Accessor

```ruby
 class Person
	 attr_reader :name #Read only
	 attr_writer :age #Writer only
	 attr_accessor :profession #Read and Write
	def initialize(name,age,profession)
		@name=name
		@age=age
		@profession=profession
	end
end
person = Person.new("Rajat",30,"Engineer")

puts person.name
person.age=24
```

## Module
Modules contains a set of  methods. They are like class but cannot create instance variation and can't have subclasses.
```ruby
module Circle
	PI=3.14
	def Circle.area(radius)
		PI*radius**2
	end

```