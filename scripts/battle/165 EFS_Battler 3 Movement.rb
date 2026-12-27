#==============================================================================
# ■ Game_Character (分割定义 3)
#------------------------------------------------------------------------------
# 　处理角色的类。本类作为 Game_Player 类与 Game_Event
# 类的超级类使用。
#==============================================================================

class EFS_Battler < Game_Character
   
  #--------------------------------------------------------------------------
  # ● 接近某战士的方向
  #--------------------------------------------------------------------------
  def turn_toward_fighter(fighter)
    return if fighter == nil
    # 求得与某战士的坐标差
    sx = @x - fighter.x
    sy = @y - fighter.y
    # 坐标相等的场合下
    if sx == 0 and sy == 0
      return
    end
    # 横侧距离长的情况下
    if sx.abs > sy.abs
      # 将左右方向变更为朝向某战士的方向
      sx > 0 ? turn_left : turn_right
    # 竖侧距离长的情况下
    else
      # 将上下方向变更为朝向某战士的方向
      sy > 0 ? turn_up : turn_down
    end
    d = fighter.direction
    fix_x = d == 4 ? -1 : d == 6 ? 1 : 0
    fix_y = d == 2 ? 1 : d == 8 ? -1 : 0  
    
   #check_event_trigger_touch(@x+fix_x,@y+fix_y)
    
    
    
 end

 #-------------------------------------------------------------------------- 
 # ● 移动类型 : 接近主角
 #-------------------------------------------------------------------------- 
 def move_type_toward_leader
    return if @leader == nil
   # 随机 0～5 的分支 

   #如果在光荣圈
   if in_square?(@leader.x,@leader.y,2) #and rand(2)==0
     
     unless @closet_enermy.nil?
       if @closet_enermy.in_square?(@leader.x,@leader.y,3)
         
         unless @is_arc
           move_type_toward_event(@closet_enermy) 
         else
           turn_toward_fighter(@closet_enermy)
         end
       end  
       
     else  
        case @leader.direction
        when 2
          turn_down
        when 4
          turn_left
        when 6
          turn_right
        when 8
          turn_up
        end
       
       
     end  
     
     
     
     
   else #如果不在圈子里
   
     d = self.direction
     x_plus = (d == 4 ? -1 : d == 6 ? 1 : 0)
     y_plus = (d == 8 ? -1 : d == 2 ? 1 : 0)
    if passable?(@x+x_plus, @y+y_plus, d)
       move_toward_xy(@leader.x,@leader.y) 
    else
       move_random
    end

    
  end
    
    
    
    
     
 end 

=begin
 
 #-------------------------------------------------------------------------- 
 # ● 移动类型 : 接近XY 
 #-------------------------------------------------------------------------- 
 def move_type_toward_leader
    return if @leader == nil
   # 随机 0～5 的分支 

     d = @leader.direction
     x_plus = (d == 4 ? 3 : d == 6 ? -3 : 0)
     y_plus = (d == 8 ? 3 : d == 2 ? -3 : 0)
    if passable?(@x+x_plus, @y+y_plus, d)
       move_toward_xy(@leader.x + x_plus,@leader.y + y_plus) 
    else
       move_random
    end


     
 end 
 
 
 
=end 
 
 
  #--------------------------------------------------------------------------
  # ● 背向某战士的方向
  #--------------------------------------------------------------------------
  def turn_away_from_fighter(fighter)
    return if fighter == nil
    # 求得与某战士的坐标差
    sx = @x - fighter.x
    sy = @y - fighter.y
    # 坐标相等的场合下
    if sx == 0 and sy == 0
      return
    end
    # 横侧距离长的情况下
    if sx.abs > sy.abs
      # 将左右方向变更为背离某战士的方向
      sx > 0 ? turn_right : turn_left
    # 竖侧距离长的情况下
    else
      # 将上下方向变更为背离某战士的方向
      sy > 0 ? turn_down : turn_up
    end
  end
 #-------------------------------------------------------------------------- 
 # ● 移动类型 : 接近XY 
 #-------------------------------------------------------------------------- 
 def move_type_toward_xy(x, y) 
   # return if self.moving? or self.attack? or self.guard?
   
   
   if @x == x and @y == y
     @reach_guard_position = true
     turn_toward_fighter(@closet_enermy)
     #p check_fighter_distance(@closet_enermy)
      if wait? and check_fighter_distance(@closet_enermy) <= 3
        @character_name = @basic_character_name + "-def"
      else
          if wait?
           @character_name = @basic_character_name
          end  
      end 
      
      
     return
    end  
    @reach_guard_position = false
     d = self.direction
     x_plus = (d == 4 ? -1 : d == 6 ? 1 : 0)
     y_plus = (d == 8 ? -1 : d == 2 ? 1 : 0)
    if passable?(@x+x_plus, @y+y_plus, d)
       move_toward_xy(x,y) 
    else
       move_random
    end     





 end 
 
=begin
    @temp_run_away_count = 0
    @old_move_type_before_runaway = @move_type
    
    @group_move_type = 4
    @fighter.each do |f|
    next if f.dead? or f.removed 
    f.animation_id = 123
    f.move_type = 4 
=end
 def start_temp_runaway
   return if @is_cal or @move_type == 4 or @move_type == 1
   action_cancel
   animation_reset
   @old_move_type_before_runaway = @move_type
   @move_type = 4 
   @animation_id = 123
   @temp_run_away_count = 7
  
   
 end
 
  #-------------------------------------------------------------------------- 
 # ● 移动类型 : 逃跑
 #-------------------------------------------------------------------------- 
 def move_type_retreat(x, y) 
   

   
   
   
   if @x == x and @y == y and @temp_run_away_count==0
      update_runing_away
      return
    end  
    
   if @temp_run_away_count > 0
    #  p @temp_run_away_count
     @temp_run_away_count -= 1
     if @temp_run_away_count == 0
     @move_type = @old_move_type_before_runaway
     @animation_id = 1
     return
     end
   end 
    
    
   
   # 随机 0～5 的分支 
   case rand(5) 
   when 0..3  # 接近主角 
     move_toward_xy(x,y) 
   when 4  # 随机 
     move_random #if not self.moving?
   when 5  # 前进一步 
     move_forward 
   end 
 end 
 
 
 #-------------------------------------------------------------------------- 
 # ● 接近事件 
 #    event_id : 事件编号 
 #-------------------------------------------------------------------------- 
 def move_toward_xy(x,y) 
   # 求得与事件的坐标差 
   sx = @x - x
   sy = @y - y
   # 坐标相等情况下 
   if sx == 0 and sy == 0 
     return 
   end 
   # 求得差的绝对值 
   abs_sx = sx.abs 
   abs_sy = sy.abs 
   # 横距离与纵距离相等的情况下 
   if abs_sx == abs_sy 
     # 随机将边数增加 1 
     rand(2) == 0 ? abs_sx += 1 : abs_sy += 1 
   end 
   # 横侧距离长的情况下 
   if abs_sx > abs_sy 
     # 左右方向优先。向事件移动 
     sx > 0 ? move_left : move_right 
     if not moving? and sy != 0 
       sy > 0 ? move_up : move_down
     end 
   # 竖侧距离长的情况下 
   else 
     # 上下方向优先。向事件移动 
     sy > 0 ? move_up : move_down 
     if not moving? and sx != 0 
       sx > 0 ? move_left : move_right
     end 
   end 
   
 end  
 #-------------------------------------------------------------------------- 
 # ● 移动类型 : 接近事件 
 #-------------------------------------------------------------------------- 
 def move_type_toward_event(event, ai = 6) 
   # 指定自身的情况下不执行动作 
   if event == self or event ==nil
     return 
   end 
     d = self.direction
     x_plus = (d == 4 ? -1 : d == 6 ? 1 : 0)
     y_plus = (d == 8 ? -1 : d == 2 ? 1 : 0)
    if passable?(@x+x_plus, @y+y_plus, d)
       move_toward_event(event) 
    else
       move_random
    end  




 end 

 #-------------------------------------------------------------------------- 
 # ● 接近事件 
 #    event_id : 事件编号 
 #-------------------------------------------------------------------------- 
 def move_toward_event(event) 
   # 指定自身的情况下不执行动作 
   if event == self or event ==nil 
     return 
   end 
   # 求得与事件的坐标差 
   sx = @x - event.x 
   sy = @y - event.y 
   # 坐标相等情况下 
   if sx == 0 and sy == 0 
     return 
   end 
   # 求得差的绝对值 
   abs_sx = sx.abs 
   abs_sy = sy.abs 
   # 横距离与纵距离相等的情况下 
   if abs_sx == abs_sy 
     # 随机将边数增加 1 
     rand(2) == 0 ? abs_sx += 1 : abs_sy += 1 
   end 
   # 横侧距离长的情况下 
   if abs_sx > abs_sy 
     # 左右方向优先。向事件移动 
     sx > 0 ? move_left : move_right 
     if not moving? and sy != 0 
       sy > 0 ? move_up : move_down 
     end 
   # 竖侧距离长的情况下 
   else 
     # 上下方向优先。向事件移动 
     sy > 0 ? move_up : move_down 
     if not moving? and sx != 0 
       sx > 0 ? move_left : move_right 
     end 
   end 
   
 end 
  #--------------------------------------------------------------------------
  # ● 往后跳
  #--------------------------------------------------------------------------
  def jump_back(num)
    case @direction
    when 2
      jump_direction_fix(0, -num)
    when 4
      jump_direction_fix(num, 0)
    when 6
      jump_direction_fix(-num, 0)
    when 8
      jump_direction_fix(0, num)
    end
  end
  
  
  #--------------------------------------------------------------------------
  # ● 移动类型 : 胜利
  #--------------------------------------------------------------------------
  def move_type_victory
    # 随机 0～5 的分支
    case rand(8)
    when 0..3  # 随机
      move_random
    when 4  # 前进一步
      move_forward
      #jump(0,0)
    when 5  # 暂时停止
      jump(0,0) unless @heavy
    end
  end
  
  
  
  #--------------------------------------------------------------------------
  # ● 跳跃
  #     x_plus : X 坐标增加值
  #     y_plus : Y 坐标增加值
  #--------------------------------------------------------------------------
  def jump_direction_fix(x_plus, y_plus)
    # 计算新的坐标
    new_x = @x + x_plus
    new_y = @y + y_plus
    # 增加值为 (0,0) 的情况下、跳跃目标可以通行的场合
    if (x_plus == 0 and y_plus == 0) or passable?(new_x, new_y, 0)
      # 矫正姿势
      straighten
      # 更新坐标
      @x = new_x
      @y = new_y
      # 距计算距离
      distance = Math.sqrt(x_plus * x_plus + y_plus * y_plus).round
      # 设置跳跃记数
      @jump_peak = 10 + distance - @move_speed
      @jump_count = @jump_peak * 2
      # 清除停止记数信息
      @stop_count = 0
    end
  end

  
  #--------------------------------------------------------------------------
  # ● 把人炸飞
  #--------------------------------------------------------------------------
  
  def zhafei(x,y,center_power)
    if @x == x and @y == y
      turn_random
      if @heavy 
      jump_back(center_power/2)
      else
      jump_back(center_power)
      end
    else  
     d = (@x - x).abs + (@y - y).abs
     fly = (center_power/(d+0.0) ).round
     turn_toward_xy(x,y)
      if @heavy 
      jump_back(fly/2)
      else
      jump_back(fly)
      end
    end
   
   
  end
  

  #--------------------------------------------------------------------------
  # ● 可以通行判定
  #     x : X 坐标
  #     y : Y 坐标
  #     d : 方向 (0,2,4,6,8)  ※ 0 = 全方向不能通行的情况判定 (跳跃用)
  #--------------------------------------------------------------------------
  
  def passable?(x, y, d)
    # 求得新的坐标
    new_x = x + (d == 6 ? 1 : d == 4 ? -1 : 0)
    new_y = y + (d == 2 ? 1 : d == 8 ? -1 : 0)
    # 坐标在地图以外的情况
    unless $game_map.valid?(new_x, new_y)
      # 不能通行
      return false
    end
    # 穿透是 ON 的情况下
    if @through
      # 可以通行
      return true
    end
    # 移动者的元件无法来到指定方向的情况下
    unless $game_map.passable?(x, y, d, self)
      # 通行不可
      return false
    end
    # 从指定方向不能进入到移动处的元件的情况下
    unless $game_map.passable?(new_x, new_y, 10 - d)
      # 不能通行
      return false
    end
    # 循环全部事件
    for event in $game_map.events.values
      # 事件坐标于移动目标坐标一致的情况下
      if event.x == new_x and event.y == new_y
        # 穿透为 ON
        unless event.through
          # 自己就是事件的情况下
          if self != $game_player
            # 不能通行
            return false
          end
          # 自己是主角、对方的图形是角色的情况下
          if event.character_name != ""
            # 不能通行
            return false
          end
        end
      end
    end
    # 循环全部战士
    
   # if @move_type == 1
     for f in $game_map.fighters.values
      # 事件坐标于移动目标坐标一致的情况下
      if f.x == new_x and f.y == new_y
        # 穿透为 ON
        unless f.through
          
          return false if f.team != @team
          return true if @move_type == 1 and ! @reach_guard_position  # and ! self.is_a?(EFS_Hero)
          
          
          
          
          return false if f.group != @group
          
          return false if f.move_type != 2 or @move_type != 2
          
          
        end
      end
    end
   # end #if @move_type == 1
    # 可以通行
    return true
  end

  
  
  
  
end
