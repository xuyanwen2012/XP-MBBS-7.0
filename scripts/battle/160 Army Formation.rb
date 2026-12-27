#==============================================================================
# ■ EFS_Groups
#------------------------------------------------------------------------------
# 　处理小队的类。
#==============================================================================

class EFS_Army_Formation
  #--------------------------------------------------------------------------
  # ● 定义实例变量
  #--------------------------------------------------------------------------               
  attr_accessor :fighter
  
  DISTANCE_BETWEEN = 2
  
  #--------------------------------------------------------------------------
  # ● 初始化对像
  #  type: 类型。 1 十字阵
  #--------------------------------------------------------------------------
  def initialize(army,type)
    if army.is_a?(Array)
     @groups = army
    else  
    @groups = army.member
    end
    @type = type
  end
  
  
  #--------------------------------------------------------------------------
  # ● 初始化对像
  #  type: 类型。 1 十字阵
  #--------------------------------------------------------------------------
  def start(x,y,d,g=false)
   # return if @groups == nil or @groups[0] == nil
 #  for i in 0...4
#   return if  @groups[i] == nil
  # end
   
    calculate_formation_a(d)
    case @type
    when 1  
      set_up_formation_a(x,y,d,g)
    when 2  
      p "tbd"
    when 3  
      p "tbd"
    end
  end
  
  #########################
  def set_captain_xy(captain,x,y)
    captain.set_goal_xy(x,y)
  end  
  ##########预算###########
  def calculate_formation_a(d)
#    p d
    distance_between = DISTANCE_BETWEEN
    @groups.each do |group|
    next unless group.aviliable?
    group.calculate_rect_size(d)
    end  
    length = 0
    height = 0
    x_count = 0
    y_count = 0
    case d
    when 2,8#---------------------------
      y_count = -1
      y_count += 1 if @groups[0].aviliable? 
      y_count += 1 if @groups[3].aviliable?
      y_count += 1 if @groups[4].aviliable?
      x_count = -1
      x_count += 1 if @groups[0].aviliable?
      x_count += 1 if @groups[1].aviliable?
      x_count += 1 if @groups[2].aviliable?
       if @groups[1].aviliable?
         length += @groups[1].get_length
       end
       if @groups[0].aviliable?
         length += @groups[0].get_length
       end
       if @groups[2].aviliable?
         length += @groups[2].get_length
       end
      list = []
      list.push @groups[4].get_length if @groups[4].aviliable?
      list.push @groups[3].get_length if @groups[3].aviliable?
      list.push length
      length = list.max
       if @groups[3].aviliable?
         height += @groups[3].get_height
       end
       if @groups[0].aviliable?
         height += @groups[0].get_height
       end
       if @groups[4].aviliable?
         height += @groups[4].get_height
       end
      list = []
      list.push @groups[1].get_height if @groups[1].aviliable?
      list.push @groups[2].get_height if @groups[2].aviliable?
      list.push height
      height = list.max
    when 4,6#---------------------------------------------------------------------
      y_count = -1
      y_count += 1 if @groups[0].aviliable? 
      y_count += 1 if @groups[1].aviliable?
      y_count += 1 if @groups[2].aviliable?
      x_count = -1
      x_count += 1 if @groups[0].aviliable?
      x_count += 1 if @groups[4].aviliable?
      x_count += 1 if @groups[3].aviliable?
       if @groups[4].aviliable?
         length += @groups[4].get_height
       end
       if @groups[0].aviliable?
         length += @groups[0].get_height
       end
       if @groups[3].aviliable?
         length += @groups[3].get_height
       end
      list = []
      list.push @groups[1].get_height if @groups[4].aviliable?
      list.push @groups[2].get_height if @groups[3].aviliable?
      list.push length
      length = list.max
       if @groups[1].aviliable?
         height += @groups[1].get_length
       end
       if @groups[0].aviliable?
         height += @groups[0].get_length
       end
       if @groups[2].aviliable?
         height += @groups[2].get_length
       end
      list = []
      list.push @groups[3].get_length if @groups[3].aviliable?
      list.push @groups[4].get_length if @groups[4].aviliable?
      list.push height
      height = list.max
    end#case
    length += x_count*DISTANCE_BETWEEN
    height += y_count*DISTANCE_BETWEEN
    
    
    return length,height
    
  end
  
  
  
  ###############################
  # 组成A阵形
  ###############################
  def set_up_formation_a(center_x,center_y,d,goal = false)
    distance_between = DISTANCE_BETWEEN
    formations = []
    
    @groups.each do |group|
     formations.push group #EFS_Groups_Formation.new(group,d,1)
    end  

    x = center_x
    y = center_y
    
    case d
    when 2##################################
    unless formations[0].is_empty
    set_captain_xy(@groups[0].captain,x,y) 
    end
    unless formations[1].is_empty or formations[0].is_empty
    x = center_x - formations[0].get_side - distance_between - formations[1].get_side - 1
    y = center_y
    set_captain_xy(@groups[1].captain,x,y)
    end
    unless formations[2].is_empty or formations[0].is_empty
    x = center_x + formations[2].get_side + distance_between + formations[0].get_side + 1
    y = center_y
    set_captain_xy(@groups[2].captain,x,y)
    end
    unless formations[3].is_empty  
    x = center_x 
    y = center_y + formations[3].get_height + distance_between #+1
    set_captain_xy(@groups[3].captain,x,y)
    end
    unless formations[4].is_empty  or formations[0].is_empty
    x = center_x
    y = center_y  - formations[0].get_height - formations[4].get_height - distance_between + 1
    set_captain_xy(@groups[4].captain,x,y)
    end  
    when 4 ## zuo ##################################
    unless formations[0].is_empty
    set_captain_xy(@groups[0].captain,x,y)  #center
    end
    unless formations[1].is_empty
    x = center_x 
    y = center_y - formations[0].get_side + distance_between + formations[1].get_side + 1
    set_captain_xy(@groups[1].captain,x,y) # zuo
    end
    unless formations[2].is_empty
    x = center_x 
    y = center_y + formations[2].get_side + distance_between + formations[0].get_side - 1
    set_captain_xy(@groups[2].captain,x,y) #you
    end
    unless formations[3].is_empty   #you
    x = center_x - formations[0].get_height - formations[3].get_height - distance_between
    y = center_y 
    set_captain_xy(@groups[3].captain,x,y)  #qian
    end
    unless formations[4].is_empty  
    x = center_x + formations[4].get_height + distance_between +1
    y = center_y 
    set_captain_xy(@groups[4].captain,x,y) #hou
    end
    when 6  ##########################
    unless formations[0].is_empty 
    set_captain_xy(@groups[0].captain,x,y) 
    end
    unless formations[1].is_empty or formations[0].is_empty
    x = center_x 
    y = center_y - formations[0].get_side - distance_between - formations[1].get_side - 1
    set_captain_xy(@groups[1].captain,x,y)
    end
    unless formations[2].is_empty or formations[0].is_empty
    x = center_x 
    y = center_y + formations[2].get_side + distance_between + formations[0].get_side + 1
    set_captain_xy(@groups[2].captain,x,y)
    end
    unless formations[3].is_empty  or formations[0].is_empty
    x = center_x + formations[0].get_height + formations[3].get_height + distance_between
    y = center_y 
    set_captain_xy(@groups[3].captain,x,y)
    end
    unless formations[4].is_empty  
    x = center_x - formations[4].get_height - distance_between -1
    y = center_y 
    set_captain_xy(@groups[4].captain,x,y)
    end
    when 8 ######################################
    unless formations[0].is_empty 
    set_captain_xy(@groups[0].captain,x,y) 
    end
    unless formations[1].is_empty or formations[0].is_empty
    x = center_x - formations[0].get_side - distance_between - formations[1].get_side - 1
    y = center_y
    set_captain_xy(@groups[1].captain,x,y)
    end
    unless formations[2].is_empty or formations[0].is_empty
    x = center_x + formations[2].get_side + distance_between + formations[0].get_side + 1
    y = center_y
    set_captain_xy(@groups[2].captain,x,y)
    end
    unless formations[3].is_empty  
    x = center_x 
    y = center_y - formations[3].get_height - distance_between #-1
    set_captain_xy(@groups[3].captain,x,y)
    end
    unless formations[4].is_empty  or formations[0].is_empty
    x = center_x
    y = center_y  + formations[0].get_height + formations[4].get_height + distance_between - 1
    set_captain_xy(@groups[4].captain,x,y)
    end
  end  #casse
  
  if goal == false
  @groups.each do |group|
    next unless group.aviliable?
    cp = group.captain
    cp.moveto(cp.goal_x,cp.goal_y)
    cp.direction = d
    #Graphics.update
    #p 1
  end  
  end
  
  @groups.each do |group|
  group.set_up_rect(d,1,goal)
  end  


  end  

  
  
end
  
