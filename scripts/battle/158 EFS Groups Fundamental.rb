#==============================================================================
# ■ EFS_Groups
#------------------------------------------------------------------------------
# 　处理小队的类。
#==============================================================================

class EFS_Groups
  #--------------------------------------------------------------------------
  # ● 定义实例变量
  #--------------------------------------------------------------------------               
  attr_accessor :fighter
  attr_accessor :engaged
  attr_accessor :team
  attr_accessor :morale
  attr_accessor :group_move_type
  attr_reader   :flag
  attr_accessor :army
  attr_reader   :alive_while_starting
  attr_accessor :name
  attr_reader   :group_type
  #--------------------------------------------------------------------------
  # ● 初始化对像
  #--------------------------------------------------------------------------
  def initialize(arg = [])
    @fighter = []
    @fighter = arg
    @target_group = []
    
    @group_move_type = 0 
    @team = 0
    @army = nil
    
    #队伍类型
    #
    #
    @group_type = calculate_group_type
    refresh
#    p @group_type
    #============TEST============
    @flag = "test-flag"
    @engage_range = 8
    @name = "小队"
    
    case @group_type
    when 1
      @engage_range = 6
    when 2
      @engage_range = 4
    when 3  
      @engage_range = 4
    when 4
      @engage_range = 9
    when 5  
      @engage_range = calculate_avg_engage_range
    when 0  
      @engage_range = 6
    end
    
  end
  
  #--------------------------------------------------------------------------
  # ● 增加士兵（列表）
  #--------------------------------------------------------------------------
  def attach_fighters(arg = [])
    @fighter = @fighter + arg
  end
  #--------------------------------------------------------------------------
  # ● 刷新
  #--------------------------------------------------------------------------
  def refresh
    @morale = calculate_avg_morale            #group morale 0 - 100  
    @alive_while_starting = @fighter.size
    @alive_count = @alive_while_starting
  end
  
  #--------------------------------------------------------------------------
  # ● 关联SRPG军队
  #--------------------------------------------------------------------------
  def set_army(army)
    @army = army
  end
  
  #--------------------------------------------------------------------------
  # ● 设置队伍类型
  #--------------------------------------------------------------------------
  def set_group_type(t)
    @group_type = t
  end
  def calculate_group_type
    num_light_inf = 0
    num_heavy_inf = 0
    num_spear_inf = 0
    num_cav = 0
    num_archer = 0
    num_else = 0
    @fighter.each do |f|
      if f.label == 1
        if f.anti_cav > 0
          num_spear_inf += 1
        else  
          num_light_inf += 1
        end
      elsif f.label == 2 
        if f.anti_cav > 0
          num_spear_inf += 1
        else  
          num_heavy_inf += 1
        end
      elsif f.label == 3 or f.label == 4 or f.label == 6 
        num_cav+=1
      elsif f.label == 5 
        num_archer += 1
      elsif f.label == 7 or f.label == 8 
        num_else += 1
      else
        num_else += 1
      end  #if label
      
    end # each do
    
      sum = @fighter.size
      if num_light_inf/sum.to_f >= 0.5 
      #轻步兵团
      @group_type = 1
      elsif num_heavy_inf/sum.to_f >= 0.5  
      #重步兵团
      @group_type =  2
      elsif num_spear_inf/sum.to_f >= 0.5  
      #枪兵团
      @group_type =  3
      elsif num_cav/sum.to_f >= 0.5    
      #骑兵团
      @group_type =  4
      elsif num_archer/sum.to_f >= 0.5   
      #远程团
      @group_type =  5
      else
      #混编团
      @group_type =  0
      end        
      
      
      
      
      
      
  end  
  #--------------------------------------------------------------------------
  # ● 关联队伍
  #--------------------------------------------------------------------------  
  def set_team(t)
   @team = t
  end
  def gain_morale(num)
    #cp = captain
    #return if cp == nil
    #cp.add_to_popup_list("+  "+num.to_s,false,10)
    @morale += num
    @morale = 100 if @morale >100
  end
  def lose_morale(num)
    #cp = captain
    #return if cp == nil
    #cp.add_to_popup_list("-  "+num.to_s,false,10)
    @morale -= num
    retreat if @morale <= 0
  end
  #--------------------------------------------------------------------------
  # ● 更新士气 
  #--------------------------------------------------------------------------
   
  def update_morale
    
    if (1-get_zhansun_inbattle)*100 >= @morale/2 + @army.morale/2
      retreat 
    end  
    
  end  
  #--------------------------------------------------------------------------
  # ● 算平均士气
  #--------------------------------------------------------------------------
  def calculate_avg_morale
    sum = 0
    num = 0
     @fighter.each do |f|
       next if f.dead? #or f.removed
       sum += f.morale
       num+=1
     end  
     return 0 if num == 0
    return sum/num
  end
  #--------------------------------------------------------------------------
  # ● 判断团灭否
  #--------------------------------------------------------------------------
  def get_all_dead
    @fighter.each do |f|
       return false unless f.dead? 
    end  
    return true
  end  
  def aviliable?
    @fighter.each do |f|
       return true if not f.dead? and not f.removed
    end  
    return false
  end
  #--------------------------------------------------------------------------
  # ● 冲锋
  #--------------------------------------------------------------------------
  def charge(force = false)
    return if @group_move_type==3 and not force 
    cp = captain
    return if cp==nil
    cp.add_to_popup_list("突击",false,1)
    $game_screen.start_shake(1,2,90)
    @group_move_type = 3
    Audio.se_play("Audio/SE/rush_"+ (rand(4)+1).to_s,se_v, 100) if @fighter.size >= 5
    
    set_move_type(3)
    
=begin
    @fighter.each do |f|
    next if f.dead? or f.move_type == 4 or f.removed
    f.move_type = 3
#    f.remove_state([6,7])
    #f.add_state(5)
   end
=end  
  end  
  #--------------------------------------------------------------------------
  # ● 撤退
  #--------------------------------------------------------------------------
  def retreat
    cp = captain
    return if @group_move_type==4 or cp == nil# or @has_deal_retreat
    #消息
    cp.add_to_popup_list("撤退",false,1)
    str = @team == 1 ? "惨酷的消息！我军": "好消息！敌军" 
    Notification.post(str+"一只小队溃不成军")
    

    #if @army.player_team
    
    #else
      
    #end  
    #@has_deal_retreat = true
    @group_move_type = 4
    @fighter.each do |f|
    next if f.dead? or f.removed 
    f.animation_id = 123
    f.move_type = 4 
    end
    #全军-士气
    
    #@army.lose_morale(100/@all_num_groups)
    #@army.target.gain_morale(100/@all_num_groups)
  
  end 
  #--------------------------------------------------------------------------
  # ● 删除死亡士兵
  #--------------------------------------------------------------------------
  def delete_dead_fighters
    dead_fighter = []
    @fighter.each do |f|
      dead_fighter.push f if f.dead? and f.killed
    end
    dead_fighter.each do |f|
      @fighter.delete(f)
    end  
  end
  #--------------------------------------------------------------------------
  # ● 获得队长
  #--------------------------------------------------------------------------
  def captain
    @fighter.each do |f|
    next if f.dead?
    return f
    end
    return nil
  end
  
  #--------------------------------------------------------------------------
  # ● 战斗前准备
  #-------------------------------------------------------------------------- 
  def refill
    @group_move_type == 0
    @morale = 0 if @morale < 0
    @morale = calculate_avg_morale
    alive = 0
     @fighter.each do |f|
       (f.refill;alive+=1) unless f.dead?
     end  
     @alive_while_starting = alive
     @alive_count = alive
     @all_num_groups = @army.avilable_groups
     @has_deal_retreat = false
     
     return if captain.nil?
     #施加队长技能
     state =  self.captain.captain_skill
     if state != nil
     add_state(state)
     end
   
  end   
  
  
  def one_get_killed
    @alive_count -= 1
  end  
  
  def get_zhansun_inbattle
    return @alive_count/(@alive_while_starting+0.0)
  end
  #--------------------------------------------------------------------------
  # ● 获得队伍战斗力
  #-------------------------------------------------------------------------- 
  def calculate_effective
    sum = 0
    @fighter.each do|f|
      next if f.dead?
      # + 
      num = ((f.calculate_atk_effective+f.calculate_def_effective+0.0))*f.calculate_battle_effective
      sum += num
    end
    return Integer(sum/100.0)#.round
  end
  #--------------------------------------------------------------------------
  # ● 判断交战目标(如果防守模式返回没有)
  #--------------------------------------------------------------------------
  def set_target(target_group=[])
    @target_group = target_group
  end
  def get_target
    return @target_group
  end 
  
  #--------------------------------------------------------------------------
  # ● 被远程攻击的数量
  #--------------------------------------------------------------------------
  def get_num_hit_by_missile
    sum = 0
    @fighter.each do|f|
      sum += f.hit_by_missile
    end
    return sum
  end
  def reduce_num_hit_by_missile
    @fighter.each do|f|
      f.reduce_level_hit_by_missile
    end
    
  end  
  #--------------------------------------------------------------------------
  # ● 是否进入冲刺距离 以及操作
  #--------------------------------------------------------------------------  
  def check_engage(range)
    return  range <= @engage_range ? true : false 
  end

  #前进指令
  def advance_forward(block = 1,direction = nil)

     cp = captain
     for i in 0...block
     cp.direction = direction if direction!=nil
     
     cp.move_forward
     end
   
     set_up_rect(cp.direction,1)
     @fighter.each do|f|      
       next if f.dead?
          f.set_goal_xy(f.x,f.y) if f == cp
        next if f.move_type == 4 or f.removed
          f.move_type = 1
     end
      
    
    
  end
 
  def calculate_zhansun
    total = @fighter.size+0.0
    alive = 0
      @fighter.each do|f|      
        next if f.dead?
        alive+=1
      end
    return Integer(alive/total)
    
  end   
  #--------------------------------------------------------------------------
  # ● 音量控制
  #-------------------------------------------------------------------------- 
  def heal(amount)
    @fighter.each do |f|
      f.heal(amount)
    end
  end
  
  
  #--------------------------------------------------------------------------
  # ● 音量控制
  #-------------------------------------------------------------------------- 
  def se_v
    return 0 if $scene.efs_story_mode
    cp = captain
    unless $scene.player_controll
    d = (cp.x - $game_player.x).abs + (cp.y - $game_player.y).abs
    else
    d = (cp.x - cp.leader.x).abs + (cp.y - cp.leader.y).abs
    end
    v = 100 - d*4
    return 0 if v <= 0
    return v
  end  

  #--------------------------------------------------------------------------
  # ● 添加状态
  #--------------------------------------------------------------------------
  def add_state(id)
     @fighter.each do |f|
        f.add_state(id)
      end  
      @morale = calculate_avg_morale
  end
  def add_const_state(id)
     @fighter.each do |f|
        f.add_const_state(id)
      end  
      @morale = calculate_avg_morale
  end  
  def remove_const_state(id)
     @fighter.each do |f|
        f.remove_const_state(id)
      end  
      @morale = calculate_avg_morale
  end
  def calculate_const_state
    @fighter.each do |f|
        f.calculate_const_state
        f.morale = f.base_morale
    end  
    @morale = calculate_avg_morale
    
    
  end  
  
  
  
  def calculate_avg_engage_range
    sum = 0
    num = 0
    @fighter.each do |f|
      next if not f.label == 5 and not f.label == 6
      num+=1
      sum+=f.engage_range
    end
    return 5 if num == 0
    
    return (sum/num).round - 1
    
  end  
  
  
  
  
  
end
