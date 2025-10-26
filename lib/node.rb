class Node
  attr_accessor :value, :top , :bottom , :right , :left , :edges
  def initialize(value)
    @value = value
    @top = nil
    @bottom = nil
    @right = nil
    @left = nil
    @edges = []
  end
end
