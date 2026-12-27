#==============================================================================
# ■ EFS_Arrow
#------------------------------------------------------------------------------
# 　定义弓箭失的类 
#==============================================================================
class Game_Missile
  
  DISAPPEAR_TIME = 3000
  
  
  attr_accessor   :arrived
  attr_accessor   :x
  attr_accessor   :y
  attr_accessor   :stop_count
  attr_accessor   :removed
  attr_accessor   :character_name
  attr_accessor   :direction
  attr_accessor   :d_name
  attr_accessor   :angleX
  
  attr_reader     :opacity
  #--------------------------------------------------------------------------
  # ● 初始化数据
  # （对象，x+坐标,y+坐标，是否击中了，飞行物模型名字，掉落物品模型名字，飞行类）
  #  飞行类：
  #  0 表示 普通抛物线（如弓箭)  1 表示 不旋转 （比如石头） 2 表示 旋转（如飞斧）
  #--------------------------------------------------------------------------
  def initialize(fighter,x_plus,y_plus,hit,target,name,d_name,fly_type,drop_se,drop_se_num)
    @fly_type = fly_type
    @hit = hit
    @name = name
    @d_name = d_name
    @character_name = name
    @x = fighter.x
    @y = fighter.y
    @jump_count = 0
    @jump_peak = 0
    @move_speed = 6
    @stop_count = 0
    @arrived = false
    @removed = false
    @direction = fighter.direction
    @drop_se = drop_se
    @drop_se_num = drop_se_num
    
    @target_x = 0
    @target_y = 0
    
    @real_x = fighter.x * 128 - 100
    @real_y = fighter.y * 128 - 128

    case @direction
    when 2
      @base_angle = 180
    when 4
      @base_angle = 90
    when 6
      @base_angle = 270
    when 8
      @base_angle = 0
    end 
    
    @angle = 0
    @delta_angle = 0
    
    jump(x_plus, y_plus)
    
    case @direction
    when 2
      @angleX = @base_angle
    when 4
      @angleX = @base_angle-@angle
    when 6
      @angleX = @base_angle+@angle
    when 8
      @angleX = @base_angle
    end 
    
    @fighter = fighter
    @targett = target
    
    
    @disappear_time = Wzj::DEFAULT_ARROW_DISAPPEAR_TIME
    @opacity = 255
  end
  
  
  
  
  
  
  #--------------------------------------------------------------------------
  # ● 获取画面 X 坐标
  #--------------------------------------------------------------------------
  def screen_x
    # 通过实际坐标和地图的显示位置来求得画面坐标
    return (@real_x - $game_map.display_x + 3) / 4 + 16
  end
  #--------------------------------------------------------------------------
  # ● 获取画面 Y 坐标
  #--------------------------------------------------------------------------
  def screen_y
    # 通过实际坐标和地图的显示位置来求得画面坐标
    y = (@real_y - $game_map.display_y + 3) / 4 + 32
    # 取跳跃计数小的 Y 坐标
    if @jump_count >= @jump_peak
      n = @jump_count - @jump_peak
    else
      n = @jump_peak - @jump_count
    end
    return y - (@jump_peak * @jump_peak - n * n) / 2
  end
  
  
  #--------------------------------------------------------------------------
  # ● 跳跃
  #     x_plus : X 坐标增加值
  #     y_plus : Y 坐标增加值
  #--------------------------------------------------------------------------
  def jump(x_plus, y_plus)
    # 计算新的坐标
    new_x = @x + x_plus
    new_y = @y + y_plus
    # 更新坐标
    @x = new_x
    @y = new_y
    # 距计算距离
    distance = Math.sqrt(x_plus * x_plus + y_plus * y_plus).round
    # 设置跳跃记数
    @jump_peak = 10 + distance - @move_speed
    @jump_count = @jump_peak * 2
    
    
    if @fly_type == 0 #正常抛物线
    #angle stuff
    case @direction
    when 2
      @angleX = @base_angle
    when 4
        x2= distance/2
        y2= @jump_peak 
        @angle = Math.atan2(y2,x2)*180/Math::PI
        t = @jump_count
        @delta_angle = -2*@angle/t
    when 6
        x2= distance/2
        y2= @jump_peak 
        @angle = Math.atan2(y2,x2)*180/Math::PI
        t = @jump_count
        @delta_angle = 2*@angle/t
    when 8
      
      @angleX = @base_angle
    end
    
   elsif @fly_type == 1 #不旋转
      @angleX = @base_angle
      @delta_angle = 0
    elsif @fly_type == 2 #旋转
      @angleX = @base_angle
    @delta_angle = 25
    
   end  
    
   
   #@delta_angle -= 5
   
  end  
  
  
  
  
  
  
  #--------------------------------------------------------------------------
  # ● 跳跃中判定
  #--------------------------------------------------------------------------
  def jumping?
    # 如果跳跃中跳跃点数比 0 大
    return @jump_count > 0
  end
  #--------------------------------------------------------------------------
  # ● 更新画面 (跳跃)
  #--------------------------------------------------------------------------
  def update_jump
    # 跳跃计数减 1
    @jump_count -= 1
    # 计算新坐标
    @real_x = (@real_x * @jump_count + @x * 128- 100) / (@jump_count + 1)
    @real_y = (@real_y * @jump_count + @y * 128 - 128) / (@jump_count + 1)
    @angleX -= @delta_angle
  end
  

  
  #--------------------------------------------------------------------------
  # ● 更新
  #--------------------------------------------------------------------------
  def update
   unless @arrived
     if jumping?
       update_jump
     else
       #如果击中就处理
       if @hit
        @fighter.damage_process_shoot(@targett) unless (@targett.dead? or @targett.removed)
        @arrived = true
        @removed = true
        remove
        else  
        #否则掉落
         drop
       end
     end

   else 
    update_stop
      if @stop_count >= @disappear_time
        @removed = true
        remove
      elsif @stop_count > @disappear_time - 40
      @opacity -= 255/40
      
      end
   end  

      
 end
 
 def remove
   

 end
  #--------------------------------------------------------------------------
  # ● 落地?
  #--------------------------------------------------------------------------  
  def droped?
     return self.bitmap == RPG::Cache.character(@d_name,0)
   end
   
  def drop
    Audio.se_play("Audio/SE/"+ @drop_se+ (rand(@drop_se_num)+1).to_s,[se_v+10,100].min, 100)
      @arrived = true
  end
  
  #--------------------------------------------------------------------------
  # ● 更新画面 (停止)
  #--------------------------------------------------------------------------
  def update_stop
    @stop_count += 1
  end  
  

  #--------------------------------------------------------------------------
  # ● SE音量
  #--------------------------------------------------------------------------
  def se_v
    return 0 if @fighter == nil 
    return 0 if $scene.efs_story_mode
    unless $scene.player_controll
    d = ((@fighter.real_x - $game_player.real_x).abs + (@fighter.real_y - $game_player.real_y).abs)/128
    else
    d = ((@fighter.real_x - $scene.current_leader.real_x).abs + (@fighter.real_y - $scene.current_leader.real_y).abs)/128
    end
    v = 100 - d*4
    #p v
    return 0 if v <= 0
    return v
  end   
  

  
  
end 
