require_relative "./linked_list"
require_relative "./node"

list = LinkedList.new

list.append('dog')
list.append('cat')
list.append('parrot')
list.append('hamster')
list.append('snake')
list.append('turtle')


puts list # the output should be ( dog ) -> ( cat ) -> ( parrot ) -> ( hamster ) -> ( snake ) -> ( turtle ) -> nil

list.prepend("mouse")
puts "after appending mouse the list is #{list}"

puts "size is #{list.size}"
puts "head is  #{list.head}"
puts "tail is #{list.tail}"
puts "at index 3 is #{list.value_at(3)}"
puts "index of 'cat' is #{list.index('cat')}"
puts "pop returns #{list.pop}"
puts "after popping the list is #{list}"
puts "Contains 'rubbit' is #{list.contains?('rubbit')}"
puts "Contains 'snake' is #{list.contains?('snake')}"
list.remove_at(2)
puts "after removing item at index 2 the list is #{list}"
list.insert_at(3,"rubbit","bird")
puts "after inserting 'bubbit' and 'bird' at index 3 the list is #{list}"
