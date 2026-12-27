#==============================================================================
# ■ EFS_Groups
#------------------------------------------------------------------------------
# 　处理小队的类。
#==============================================================================

class EFS_Groups
  #--------------------------------------------------------------------------
  # ● 定义实例变量
  #--------------------------------------------------------------------------   
  
  
  
  
  def get_center_x
    return captain.x
  end  
  def get_center_y
    return captain.y
  end 
  def get_length
    return get_side*2+1
  end
  def get_height
    return @height
  end
  def get_side
    return @side
  end
  def is_empty
    return ! aviliable?
  end
  
  
  
  #--------------------------------------------------------------------------
  # ● 预算矩阵大小
  #--------------------------------------------------------------------------
  def calculate_rect_size(d,type = 1)
    @direction = d
    @type = type
    @alive_fighter = []
    @fighter.each do|f|
      @alive_fighter.push f if not f.dead? and not f.removed
    end
    #长宽比 长分子，宽分母 也就
    ratio = 4
    #士兵总数
    size_total = @alive_fighter.size
    #总行数
    line = Math.sqrt(size_total/ratio)
    line = [(line).round,1].max  
    @height = line
    @num_per_line = ratio*line
    calculate_space(d,@num_per_line)
  end
  
  
  
  
  
  
  
  #--------------------------------------------------------------------------
  # ● 组成矩阵
  #-------------------------------------------------------------------------- 
  def set_up_rect(d,type = 1,goal = false,display = false)
    #p d 
    cp = captain
    return if cp == nil
    calculate_rect_size(d)
    special_d = nil
    if goal
      special_d = d
    end  
    @space = create_space(@num_per_line,@height,0,special_d,display) #line

    
    size_total = @alive_fighter.size
    cx = goal ? cp.goal_x : cp.x
    cy = goal ? cp.goal_y : cp.y 
    cd = d
    num = 1
    case cd 
    when 2 #xia
      y =0
      loop do
        x = 1
        loop do
          left_reach_end = !@space.include?([cx-x,cy-y])
          right_reach_end =!@space.include?([cx+x,cy-y])
          unless left_reach_end  
            break if num >= size_total
            @alive_fighter[num].set_goal_xy(cx-x,cy-y) 
            num+=1 
          end
          unless right_reach_end
            break if num >= size_total
            @alive_fighter[num].set_goal_xy(cx+x,cy-y) 
            num+=1
          end
          x += 1
          break if left_reach_end and right_reach_end
        end  
        y += 1
        break if num >= size_total
        @alive_fighter[num].set_goal_xy(cx,cy-y) 
        num += 1
      end
    when 4  #zuo
      x =0
      loop do
        y = 1
        loop do
          left_reach_end = !@space.include?([cx+x,cy-y])
          right_reach_end =!@space.include?([cx+x,cy+y])
          unless left_reach_end  
            break if num >= size_total
            @alive_fighter[num].set_goal_xy(cx+x,cy-y) 
            num+=1 
          end
          unless right_reach_end
            break if num >= size_total
            @alive_fighter[num].set_goal_xy(cx+x,cy+y) 
            num+=1
          end
          y += 1
          break if left_reach_end and right_reach_end
        end  
        x += 1
        break if num >= size_total
        @alive_fighter[num].set_goal_xy(cx+x,cy) 
        num += 1
      end
    when 6 #you
      x =0
      loop do
        y = 1
        loop do
          left_reach_end = !@space.include?([cx-x,cy-y])
          right_reach_end =!@space.include?([cx-x,cy+y])
          unless left_reach_end  
            break if num >= size_total
            @alive_fighter[num].set_goal_xy(cx-x,cy-y) 
            num+=1 
          end
          unless right_reach_end
            break if num >= size_total
            @alive_fighter[num].set_goal_xy(cx-x,cy+y) 
            num+=1
          end
          y += 1
          break if left_reach_end and right_reach_end
        end  
        x += 1
        break if num >= size_total
        @alive_fighter[num].set_goal_xy(cx-x,cy) 
        num += 1
      end
    when 8 #shang    
      y =0
      loop do
        x = 1
        loop do
          left_reach_end = !@space.include?([cx-x,cy+y])
          right_reach_end =!@space.include?([cx+x,cy+y])
          unless left_reach_end  
            break if num >= size_total
            @alive_fighter[num].set_goal_xy(cx-x,cy+y) 
            num+=1 
          end
          unless right_reach_end
            break if num >= size_total
            @alive_fighter[num].set_goal_xy(cx+x,cy+y) 
            num+=1
          end
          x += 1
          break if left_reach_end and right_reach_end
        end  
        y += 1
        break if num >= size_total
        @alive_fighter[num].set_goal_xy(cx,cy+y) 
        num += 1
      end
    end #case
   set_move_type(1)
   
   return @space
   
  end   #def
  #=======================================
  #生成空地
  #=======================================
  def create_space(num_per_line,line,tideness = 0,special_d = nil,display = false)
    ce = captain
    space = []
    d = special_d != nil ? special_d : ce.direction  
    #p d
    #基本点 （队长）
    basic_x = special_d == nil ? ce.x : ce.goal_x
    basic_y = special_d == nil ? ce.y : ce.goal_y
    num_per_line_each_side = (num_per_line/2).round
    @side = num_per_line_each_side
    case d
    when 2 #↓
      for x in basic_x - num_per_line_each_side .. basic_x + num_per_line_each_side
        for y in basic_y  - line + tideness .. basic_y
          space.push [x,y]
        end
      end
      make_map_move(space,display)
      return space
    when 4 #←
      for x in basic_x .. basic_x + line - tideness
        for y in basic_y - num_per_line_each_side .. basic_y + num_per_line_each_side
          space.push [x,y]
        end
      end
      make_map_move(space,display)
      return space
      
    when 6 #→
      for x in basic_x  - line + tideness  .. basic_x
        for y in basic_y  - num_per_line_each_side .. basic_y + num_per_line_each_side
          space.push [x,y]
        end
      end
      make_map_move(space,display)
      return space
      
    when 8 #↑
      for x in basic_x - num_per_line_each_side .. basic_x + num_per_line_each_side
        for y in basic_y  .. basic_y + line + tideness
          space.push [x,y]
        end
      end
      make_map_move(space,display)
      return space
      
    end
    
    
    
  end
  
  def set_move_type(t=1)

     @fighter.each do|f|
       next if f.dead? or f.move_type == 4 or f.removed
       f.move_type = t
     end  
     
     
     
     
  end
  
  #=======================================
  #计算空地
  #=======================================
  def calculate_space(d,num_per_line)
    num_per_line_each_side = (num_per_line/2).round
    @side = num_per_line_each_side
  end
  
  def display_grid_of_indiv
    grids = []
    @fighter.each do|f|
      next if f.dead?
      grids.push [f.goal_x,f.goal_y]
    end  
    return grids
  end  
  
  
  def make_map_move(space,display = false)
    return if display == false
    for i in 0..space.size-1
      x = space[i][0]
      y = space[i][1]
      $scene.spriteset.flash_data[x, y] = 0xfe2af2
    end
  end  
  
  
  def even?(value)
  value & 1 == 0
  end    
  
###################################################end
end
