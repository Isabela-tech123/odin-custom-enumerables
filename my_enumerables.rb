module Enumerable
  
  def my_all?
    
    if block_given?
      my_each {|element| return false unless yield(element)}
    else 
      my_each {|element| return false unless element}
    end
    true
  end
  
  def my_any?
    
    if block_given?
      my_each {|element| return true if yield(element)}
      my_each {|element| return false unless yield(element)}
    end
  end

  def my_count
  num = 0
  
  if block_given?
    my_each do |element|
      if yield(element)
        num += 1
      end
    end
  else 
    my_each do |element|
      num += 1
    end
  end

  num
  end

  def my_each_with_index 
    index = 0
    if block_given?
        my_each do |element|
        yield(element, index)
        index += 1
      end 
    self
    else 
      to_enum(:my_each_with_index)
    end
  end

  def my_inject(initial_value = nil)
    return to_enum(:my_inject) unless block_given?
    sum = initial_value

    my_each do |element|
      if sum == nil
        sum == element
      else 
        sum = yield(sum, element)
      end
    end
  sum
  end

  def my_map 
    my_map_results = []
    if block_given?
      my_each do |element|
        my_map_results << yield(element) 
      end
    my_map_results
    else 
      to_enum(:my_map)
    end
  end

  def my_none?
    return to_enum(:my_none?) unless block_given?

    my_each {|element| return false if yield(element)}
    my_each  {|element| return true unless yield(element)}
  end

  def my_select
    my_select_results =  []

    if block_given?
      my_each do |element|
        my_select_results << element if  yield(element) 
        end
      my_select_results
    else
      to_enum(:my_select) 
    end
  end
end


class Array
  def my_each
    return to_enum(:my_each) unless block_given?

    self.each do |element|
      yield(element)
    end
  end
end
