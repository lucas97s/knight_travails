require_relative "node.rb"
class Graph

  attr_accessor :grid

  def initialize
    self.create_chessboard
    self.knight_travail_graphs

  end


  def create_chessboard(size = 8)
    #create grid
    @grid = Array.new(8){Array.new(8)}
    (0...size).each do |x|
      (0...size).each do |y|
        @grid[x][y] = Node.new([x,y])
      end
    end

    (0...size).each do |x|
      (0...size).each do |y|
        node = @grid[x][y]
        node.top = @grid[x][y+1] if (y+1).between?(0,7)
        node.bottom = @grid[x][y-1] if (y-1).between?(0,7)
        node.left = @grid[x-1][y] if (x-1).between?(0,7)
        node.right = @grid[x+1][y] if (x+1).between?(0,7)
      end
    end

    def knight_travail_graphs
      knight_valid_moves =[[2,1],[-2,1],[1,2],[-1,2],[2,-1],[-2,-1],[1,-2],[-2,-1]]
      knight_valid_moves.each do |x_move,y_move|
        @grid.each do |element|
          element.each do |node|
            diff_x = node.value[0] + x_move
            diff_y = node.value[1] + y_move
            if diff_x.between?(0,7) && diff_y.between?(0,7)
              node.edges.append(@grid[diff_x][diff_y])
            end
          end
        end
      end
    end
  end

  def knight_moves(start_position, end_position)
    start = @grid[start_position[0]][start_position[1]]
    target = @grid[end_position[0]][end_position[1]]
    queue = [[start,[start.value]]]
    visited = Set.new()

    until queue.empty?
      node,path = queue.shift



      if node == target
        distance = path.size - 1
        return "You have reached the target : #{target.value} through #{path}, with #{distance} steps !"

      end

      node.edges.each do |vertix|

        next if visited.include?(vertix)
        visited.add(vertix)

        queue << [vertix, path + [vertix.value]]

      end
    end

    return

  end



end