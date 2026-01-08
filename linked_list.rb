class LinkedList

  #attr_accessor :linked_list

  def initialize
    @head  = nil # head node
    @tail  = nil # tail node
  end

  def append(value) # adds a new node containing value to the end of the list.
    new_node = Node.new(value,nil)

    # if this is the first item in the list, just add a new node and make it both head and tail
    if @tail.nil?
      @head = new_node
      @tail = new_node
    else  # Otherwise make the new node the tail
      @tail.next_node = new_node
      @tail = new_node
    end
  end

  def prepend(value) # adds a new node containing value to the start of the list.
    new_node = Node.new(value,nil)

    # if this is the first item in the list, just add a new node and make it both head and tail
    if @tail.nil?
      @head = new_node
      @tail = new_node
    else  # Otherwise make the new node the tail
      new_node.next_node = @head
      @head = new_node
    end
  end

  def size # returns the total number of nodes in the list.
    return 0 if @head.nil?

    count = 1
    node = @head
    until node.next_node.nil?
      count += 1
      node = node.next_node
    end
    count
  end

  def head # return the value of the first node in the list. If the list is empty, it should return nil.
    @head.value
  end

  def tail # return the value of the final node in the list. If the list is empty, it should return nil.
    @tail.value
  end

  def value_at(index) # return the value of the node at the given index. If there’s no node at the given index, it should return nil.
    return nil if @head.nil? || index > ( size - 1 )
    return @head.value if index == 0
    node = @head
    index.times do
      node = node.next_node
    end
    node.value
  end

  def node_at(index) # return the value of the node at the given index. If there’s no node at the given index, it should return nil.
    return nil if @head.nil? || index > ( size - 1 )
    return @head.value if index == 0
    node = @head
    index.times do
      node = node.next_node
    end
    node
  end

  def pop # remove the head node from the list and return that node’s value. If called on an empty list, it should just return nil.
    return nil if @head.nil?
    val = @head.value
    @head = @head.next_node
    val
  end

  def contains?(value) # returns true if the passed in value is in the list and otherwise returns false.
    return nil if @head.nil?
    node = @head
    until node.nil?
      return true if node.value == value
      node = node.next_node
    end
    false
  end

  def index(value) # returns the index of the node containing the value. If the value isn’t found, it should return nil. If more than one node has a value matching the given value, it should return the index of the first node with the matching value.
    return nil if @head.nil?
    node = @head
    index = 0
    until node.nil?
      return index if node.value == value
      index +=1
      node = node.next_node
    end
    nil
  end

  def to_s # represent your LinkedList objects as strings, so you can print them out and preview them in the console. If the list is empty, it should return an empty string. The format should be: ( value ) -> ( value ) -> ( value ) -> nil.
    return "" if @head.nil?
    node = @head
    res = ""
    until node.nil?
      res << "( #{node.value.to_s} ) -> "
      node = node.next_node
    end
    res << "nil"
  end

  def insert_at(index, *values) # insert new nodes with the given values at the given index
    raise IndexError if index < 0 || index >= size

    current_node = node_at(index)
    prev_node = (index == 0)? nil : node_at(index-1)
    values.each do |val|
      new_node = Node.new(val,nil)
      prev_node.next_node = new_node unless prev_node.nil?
      prev_node = new_node
    end
    prev_node.next_node = current_node
  end

  def remove_at(index) # removes the node at the given index. If the given index is out of bounds (below 0 or greater than or equal to the list’s size), raise an IndexError.
    raise IndexError if index < 0 || index >= size

    if index.zero? # remove first node
      pop
    else
      prev_node = node_at(index - 1)
      next_node = index == size - 1 ? nil : node_at(index + 1)
      prev_node.next_node = next_node
    end
  end

end
