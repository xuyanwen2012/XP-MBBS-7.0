#==============================================================================
# ■ Game_Character (分割定义 1)
#------------------------------------------------------------------------------
# 　处理角色的类。本类作为 Game_Player 类与 Game_Event
# 类的超级类使用。
#==============================================================================

class EFS_Missile_Infantry < EFS_Battler
  #--------------------------------------------------------------------------
  # ● 定义实例变量
  #--------------------------------------------------------------------------
	
	attr_accessor :accuracy
	attr_accessor :engage_range
  
  attr_reader   :s_shoot_se
  attr_reader   :s_shoot_se_num
  
  attr_reader   :s_pass_by_se
  attr_reader   :s_pass_by_se_num
  attr_reader   :s_drop_se
  attr_reader   :s_drop_se_num
  attr_reader   :s_atk_se
  attr_reader   :s_atk_se_num
  
  #--------------------------------------------------------------------------
  # ● 初始化对像
  #--------------------------------------------------------------------------
  def initialize(data_id)
    super(data_id)
    @hit = false
    @shoot_count = 0
    @s_shoot_se =       Figter_data::S_SHOOT_SE[data_id]
    @s_shoot_se_num =   Figter_data::S_SHOOT_SE_NUM[data_id]
    
    @explosion_s =      Figter_data::EXPLOSION_SETTINGS[data_id]
    @engage_range_min = Figter_data::ENGAGE_RANGE_MIN[data_id]
    
  end
  def dead
    super
    @shoot_count = 0
    @stop_count=0
  end
 #--------------------------------------------------------------------------
  # ● 刷新画面
  #--------------------------------------------------------------------------
  def update
    #
    return if @removed
        #更新弹幕
    update_popup
    #更新士气
    #update_morale
    update_states
    # 连续伤害
    check_slip_damage
    
    if shootable?
      @engage_range = Figter_data::ENGAGE_RANGE[@soldier_id] 
      @ammo_max = Figter_data::AMMO_MAX[@soldier_id] 
    else
      @engage_range = 1
      @ammo_max = 0
    end    
    
    
    # 跳跃中、移动中、停止中的分
    if jumping?
      update_jump  
    elsif moving?
      update_move
    else
      
       if attack?         #攻击时
         update_atk
       elsif guard?         #防守时
         update_def  
       elsif dead?              #死亡时
         update_die
       else
         update_stop        #静止时
       end  
     
     end

    
    if @anime_count > 18 - @move_speed * 2
      if @stop_count > 0
        @pattern = @original_pattern
      else
        if attack? or guard? or dead?
          unless @dead_anime_over
          @pattern = (@pattern + 1)% 4  # 更新图形
          else
          @pattern = 3
          end  
          if dead? and @pattern == 3
            @dead_anime_over = true
          end            
          if attack? and @pattern == 3
            attack_over
            action_cancel
          end
          if guard? and @pattern == 3
            action_cancel
          end

            
          
        else
        # 更新图形
          @pattern = (@pattern + 1) % 4
        end  
          
        

        
      end
      # 清除动画计数
      @anime_count = 0
    end
    
    return if dead?
    
    
    
    # 等待中的情况下
   # if @wait_count > 0
      # 减少等待计数
   #   @wait_count -= 1
   #   return
   # end
    
    ###如果逃离了交战范围
    if not check_ready_to_fight(@target,@engage_range) and not dead?
      @target = nil
      action_cancel
    end  
    
    
    # 如果停止计数超过了一定的值(由移动频度算出)
    if @stop_count > (40 - @move_frequency * 2) * (6 - @move_frequency)
      @closet_enermy = find_closest_enermy    
    ####
    
=begin
      if @shoot_count<= 0
        if  check_ready_to_fight(@closet_enermy,@engage_range) # and not over_trigger?
          @target = @closet_enermy
          generate_atk 
          @shoot_count = @atk_fr
        end
       
      end  
=end
    
    distance = check_fighter_distance(@closet_enermy)
    if  distance <= 1 #近战距离
      @target = @closet_enermy
      generate_atk 
    elsif  distance <= @engage_range_min #预备近战距离
      
      
    elsif distance < @engage_range  #射击距离 
        if @shoot_count<= 0
          @target = @closet_enermy
          generate_atk 
          @shoot_count = @atk_fr
        end  
    end   
    
    return if attack? or guard?
      
      case @move_type
      when 1  # 坚守这里
        move_type_toward_xy(@goal_x,@goal_y)
      when 2  # 跟随主角
        move_type_toward_leader
      when 4 
        move_type_retreat(@spawn_x,@spawn_y)
      when 5  
        move_type_victory
      end
      
      
    # 等待中的情况下
      if @shoot_count > 0
        # 减少等待计数
        @shoot_count -= 1
        return if not @move_type == 4
      end
      
      
      move_type_toward_event(@closet_enermy,6) if @move_type == 3
      
    
      
      
      
    end
    
    
  end
  #--------------------------------------------------------------------------
  # ● 接触事件启动判定
  #--------------------------------------------------------------------------
  def check_event_trigger_touch(x, y)
    check_every_step_update(x,y)
  end
  #--------------------------------------------------------------------------
  # ● 判断是否与事件短兵相接
  #--------------------------------------------------------------------------   
  def check_ready_to_fight(fighter)
    return false if fighter == nil
    return ((fighter.real_x - @real_x).abs + (fighter.real_y - @real_y).abs)/128 <= 1.2
  end
  #--------------------------------------------------------------------------
  # ● 判断是否与事件短兵相接
  #--------------------------------------------------------------------------   
  def check_ready_to_fight(fighter,range)
    return false if fighter == nil
    return ((fighter.real_x - @real_x).abs + (fighter.real_y - @real_y).abs)/128 <= range
  end
  #--------------------------------------------------------------------------
  # ● 判断是否可以继续射
  #--------------------------------------------------------------------------
  def shootable?
    return @ammo > 0
  end  
  #--------------------------------------------------------------------------
  # ● 生成攻击与被攻击
  #--------------------------------------------------------------------------
  def generate_atk
    if check_ready_to_fight(@target,1)
      atk_bonus = 0
      atk_bonus += (self.anti_cav > 0 and @target.is_cal) ? @atk_skill/2 : 0
      target_def_bonus = @target.move_type == 1 ? @target.def_skill : 0
      atk_bonus -= @move_type == 1 ? @atk_skill/3 : 0 
      target_def_bonus += @target.move_type == 3 ? - @target.def_skill/2 : 0
      result = rand(@atk_skill+@target.def_skill+target_def_bonus) <= @atk_skill + atk_bonus
      if result
        @target.guard unless @target.is_a?(EFS_Hero)
        attack
      else
        #@target.attack
        @target = @closet_enermy unless has_target
        #@target.target = self unless @target.has_target
        guard
      end  
      
    else  #远程射击
      
      
      if rand(100)+1  <= get_acc
        @hit = true
      else
        @hit = false
      end
      attack 
      t = find_good_target
      @target = t unless has_target
    end  
      
  end
  
=begin
     atk_bonus = 0
      
      atk_bonus += (self.anti_cav > 0 and @target.is_cal) ? @atk_skill/2 : 0
      
      target_def_bonus = @target.move_type == 1 ? @target.def_skill : 0
      atk_bonus -= @move_type == 1 ? @atk_skill/2 : 0 
      target_def_bonus += @target.move_type == 3 ? - @target.def_skill/2 : 0
      result = rand(@atk_skill+@target.def_skill+target_def_bonus) <= @atk_skill + atk_bonus
      
      if result
        @target.guard unless @target.is_a?(EFS_Hero)
        attack
      else
        #@target.attack
        @target = @closet_enermy unless has_target
        @target.target = self unless @target.has_target
        guard
      end  
=end  
  #--------------------------------------------------------------------------
  # ● 寻找合适目标
  #--------------------------------------------------------------------------
  def find_good_target
    
    list = []
    for f in $game_map.fighters.values
      next if f.team == @team
      next if f.dead?
      #next if (f.attack? or f.guard? )  and 10 - f.direction == @direction
      d = (@x - f.x).abs + (@y - f.y).abs
      if d <= @engage_range
        list. push f
      end
      
    end
    if list.empty? 
      return @closet_enermy
    else
      return list[rand(list.size)]
    end  
    
  end

   
   
  def get_acc
      case @direction
      when 2
        return @accuracy if @target.direction == 8 or @target.direction == 2
      when 4
        return @accuracy if @target.direction == 6 or @target.direction == 4
      when 6
        return @accuracy if @target.direction == 4 or @target.direction == 6
      when 8
        return @accuracy if @target.direction == 2 or @target.direction == 8
      end  
    return @accuracy/@target.movement_speed if @target.moving? or @target.jumping? 
    return @accuracy 
  end
  
#------------------------------------------------------------------ --------
  # ● 攻击
  #--------------------------------------------------------------------------
  def attack 
    if wait?
      temp = check_ready_to_fight(@target,1)
      t = @target == nil ? @closet_enermy : @target
      turn_toward_fighter(t)
      animation_reset
      @action_mode = 1 
      if @fly_type == 3 and ! temp
      Audio.se_play("Audio/SE/"+@s_shoot_se+ (rand(@s_shoot_se_num)+1).to_s,se_v_here, 100)
      end
      @character_name = @basic_character_name + "-shoot" 
      @character_name = @basic_character_name + "-atk"  if temp

    end
  end  
  #--------------------------------------------------------------------------
  # ● 防御
  #--------------------------------------------------------------------------
  def guard 
    if wait?
      t = @target == nil ? @closet_enermy : @target
      turn_toward_fighter(t)
      animation_reset
      @action_mode = 2
      @character_name = @basic_character_name + "-def"
    end
  end  
  
  #--------------------------------------------------------------------------
  # ● 攻击结束。
  #--------------------------------------------------------------------------
  def attack_over
  
    if @closet_enermy == nil or @target == nil
    action_cancel 
    return
    end
    
    if ! check_ready_to_fight(@target,1) and check_ready_to_fight(@target,@engage_range_min)
      return
    end
      
    if @target.dead?
    t = find_good_target
    @target = t
    
    return if @target == nil
    
    end
    
    
     #转向
    turn_toward_fighter(@target)
    
    
    
    if check_ready_to_fight(@target,1)
      #近战
      #伤害计算过程
      damage_process unless (@target.dead? or @target.removed)
    else
      #放箭
      if @fly_type != 3
        Audio.se_play("Audio/SE/"+@s_shoot_se+ (rand(@s_shoot_se_num)+1).to_s,se_v_here, 100)
        shot(@target,@hit) if shootable?
      else
      #火枪手的射击
      
        musket_shot(@target,@hit) if shootable?
      
      end
      
    end  

    #行动取消
    action_cancel
    #目标取消
    @target = nil
    
  end  
  #--------------------------------------------------------------------------
  # ● 放箭
  #--------------------------------------------------------------------------
  def shot(targt,hit)
    
    
    
    
    
    if @s_pass_by_se != nil
    temp = rand(@s_pass_by_se_num)+1
    Audio.se_play("Audio/SE/"+@s_pass_by_se+ temp.to_s,se_v_here, 100)
    Audio.se_play("Audio/SE/"+@s_pass_by_se+ temp.to_s,se_v, 100)
    end
    
    x_plus = targt.x - @x
    y_plus = targt.y - @y
    a = Game_Missile.new(self,x_plus,y_plus,hit,targt,@ammo_name,@ammo_d_name,@fly_type,@s_drop_se,@s_drop_se_num)
    $game_map.missiles.push a
    $scene.spriteset.add_missiles(a)
    @ammo -= 1
    show_temp_hpbar
    
    target.add_to_popup_list("Miss",false) if not hit and target.is_a?(EFS_Hero)
    
  end
  
  
  
  
  def musket_shot(target,hit)
    if @s_pass_by_se != nil
    Audio.se_play("Audio/SE/"+@s_pass_by_se+ (rand(@s_pass_by_se_num)+1).to_s,se_v_here, 100)
    end
    show_temp_hpbar
    @ammo -= 1
    
    damage_process_shoot(target) unless (@target.dead? or @target.removed)
    
  end
  
  #--------------------------------------------------------------------------
  # ● 伤害计算 for mele
  #--------------------------------------------------------------------------
  def damage_process
    @target.show_temp_hpbar
    
        #执行特殊代码
    eval(@atk_code) if @atk_code != nil
    
    
    player_blocked = (@target.is_a?(EFS_Hero) and @target.p_blocked?(self))
    critical = false
       temp_animation_id = Wzj::HIT_ANIMATION_ID   
    d = @target.direction
    shd_armor_reduce = calculate_shd_armor_reduce(d)
    if rand(100) < @critical_hit 
      damage_reduce = 1
      @target.animation_id=Wzj::HIT_ANIMATION_ID_2 
      critical = true
    else
      damage_reduce = calculate_damage_reduce(d)
    end  
    buodong = (rand(10)-5).round
    #远程与近程攻击力转换
    #######################
    #破甲伤害计算
    damage = @bro_atk
    @target.hp -=  damage*damage_reduce
    
    if @target.is_a?(EFS_Horseman)
      damage = @base_atk+@anti_cav
    else
      damage = @base_atk+@anti_inf
    end    
    
    if not @rushed and @move_type == 3
    damage+= @charge_boun 
    @rushed = true
    end
    
    shd_armor = 0
    if @target.guard?
    shd_armor = @target.shd_hp_max * shd_armor_reduce
    end
    armor = shd_armor +@target.armor_hp_max
    
    damage = [buodong+5,(damage-armor)*damage_reduce+buodong].max
      #如果对方溃逃加成伤害
    damage = 2*damage - damage/2 if @target.move_type == 4 
    
    #如果玩家格挡住
    blocked = false
    if player_blocked
      #damage = 2*damage
      if @target.use_sp(damage)
        blocked = true
      else
          r_damage = (damage - @target.sp)/2
          @target.sp -= damage
          @target.hp -= r_damage 
      end  
    else  
      @target.hp -=  damage
    end  
    
    
    if @target.dead?
      #自己涨士气
      #gain_morale(10)
      #get_group.gain_morale(5)
        @target.dead
      #提示信息
      display_killing_msg
            #获得经验
      gain_exp(@target.exp)
    end  
    #闪烁动画
     @target.animation_id=temp_animation_id
    #如果目标是玩家控制的英雄
    if @target.is_a?(EFS_Hero)
      if blocked
      shaker(5,5,15)
      @target.add_to_popup_list("Guard",false)
      else
      shaker(5,10,20)
      unless @target.hero_get_hit_se==nil
      Audio.se_play("Audio/SE/"+@target.hero_get_hit_se+ (rand(@target.hero_get_hit_se_num)+1).to_s,100, 100)
      end      
      #Audio.se_play("Audio/SE/V_Damage"+ (rand(3)+1).to_s,100, 100)
      $game_screen.start_flash(Color.new(255,0,0,100), 5)
      @target.add_to_popup_list(damage.round,critical)
      @target.add_to_popup_list("Critical",false,15) if critical 
      end  
    end
    #演奏SE  
    if @target.guard? and   @target.direction != @direction and @target.def_se != nil
    Audio.se_play("Audio/SE/"+@target.def_se+ (rand(@target.def_se_num)+1).to_s,se_v, 100)
    else  
    Audio.se_play("Audio/SE/"+@atk_se+ (rand(@atk_se_num)+1).to_s,se_v+20, 100)
    end
    #如果玩家挡住了
    @target.blocked if blocked
     
   end  
  #--------------------------------------------------------------------------
  # ● 伤害计算2 for arrow
  #--------------------------------------------------------------------------
  def damage_process_shoot(target)
    target.show_temp_hpbar
    target.try_dodge
    
    target.set_level_hit_by_missile(1)
    
    #执行特殊代码
    eval(@atk_code) if @atk_code != nil
    
    #[4,99,true] 
    if @explosion_s != nil
      target.set_level_hit_by_missile(4)
       x = target.x
       y = target.y
       r = @explosion_s[0]
       a = @explosion_s[1]
       t = @explosion_s[2]
       $scene.EFS_Explosion(x,y,@s_base_atk,r,a,self,@team,t)
      return
    end
    
    player_blocked = (target.is_a?(EFS_Hero) and target.p_blocked?(self))
      
    critical = false
    temp_animation_id = Wzj::HIT_ANIMATION_ID   
    return if target.dead?
    d = target.direction
    shd_armor_reduce = calculate_shd_armor_reduce(d)
    if rand(100) < @critical_hit 
      damage_reduce = 1
      target.animation_id=Wzj::HIT_ANIMATION_ID_2 
      critical = true
    else
      damage_reduce = calculate_damage_reduce(d)
    end  
    buodong = (rand(10)-5).round
    #远程与近程攻击力转换
    #######################
    #破甲伤害计算
    damage = @s_bro_atk
    target.hp -=  damage*damage_reduce
    
    
    
    
    if target.is_a?(EFS_Horseman)
      damage = @s_base_atk+@anti_cav
    else
      damage = @s_base_atk+@anti_inf
    end    
    
    #damage+= @charge_boun unless @rushed 
    #@rushed = true
    
    shd_armor = 0
    if target.guard?
    shd_armor = target.shd_hp_max * shd_armor_reduce
    end
    armor = shd_armor + target.armor_hp_max
    
    damage = [buodong+5,(damage-armor)*damage_reduce+buodong].max
    #如果对方溃逃加成伤害
    damage = 2*damage - damage/2 if target.move_type == 4 
    
    #如果玩家格挡住
    blocked = false
    if player_blocked
      #damage = 2*damage
      if target.use_sp(damage)
        blocked = true
      else
          r_damage = (damage - target.sp)/2
          target.sp -= damage
          target.hp -= r_damage 
      end  
    else  
      target.hp -=  damage
    end  
    
    
    
    
    
    if target.dead?
      target.dead unless target.already_deal_dead
      display_killing_msg(target)
                  #获得经验
      gain_exp(target.exp)
    end  
    
    #闪烁动画
     target.animation_id=temp_animation_id
    #如果目标是玩家控制的英雄
    if target.is_a?(EFS_Hero)
      if blocked
      shaker(5,5,15)
      target.add_to_popup_list("Guard",false)
      else
      shaker(5,10,20)
      unless target.hero_get_hit_se==nil
      Audio.se_play("Audio/SE/"+target.hero_get_hit_se+ (rand(target.hero_get_hit_se_num)+1).to_s,100, 100)
      end      
      #Audio.se_play("Audio/SE/V_Damage"+ (rand(3)+1).to_s,100, 100)
      $game_screen.start_flash(Color.new(255,0,0,100), 5)
      target.add_to_popup_list(damage.round,critical)
      target.add_to_popup_list("Critical",false,15) if critical 
      end  
    end
    #演奏SE  
    if target.guard? and target.shd_hp > 0 and target.direction != @direction and target.def_se != nil
    Audio.se_play("Audio/SE/"+target.def_se+ (rand(target.def_se_num)+1).to_s,se_v, 100)
    else  
    Audio.se_play("Audio/SE/"+@atk_se+ (rand(@atk_se_num)+1).to_s,se_v+20, 100)
    end
    #如果玩家挡住了
    target.blocked if blocked
     
   end  
  
 #-------------------------------------------------------------------------- 
 # ● 移动类型 : 接近XY 
 #-------------------------------------------------------------------------- 
 def move_type_toward_xy(x, y) 
   # return if self.moving? or self.attack? or self.guard?
   
   
   if @x == x and @y == y
     @reach_guard_position = true
     turn_toward_fighter(@closet_enermy)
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
  
  
    #--------------------------------------------------------------------------
  # ● SE音量
  #--------------------------------------------------------------------------
  def se_v_here
    return 0 if $scene.efs_story_mode
    unless $scene.player_controll
    d = ((@real_x - $game_player.real_x).abs + (@real_y - $game_player.real_y).abs)/128
    else
    d = ((@real_x - @leader.real_x).abs + (@real_y - @leader.real_y).abs)/128
    end
    v = 100 - d*4
    return 0 if v <= 0
    return v
  end     
  
  
  # ● 初始化数据
  # （对象，x+坐标,y+坐标，是否击中了，飞行物模型名字，掉落物品模型名字，飞行类）
  #  飞行类：
  #  0 表示 普通抛物线（如弓箭)  1 表示 不旋转 （比如石头） 2 表示 旋转（如飞斧）
  def give_me_a_arrow_obj(event,x,y,hit)
   return  Game_Missile_None_EFS.new(event,x,y,hit,@ammo_name,@ammo_d_name,@fly_type,@s_drop_se,@s_drop_se_num)
  
  end
  
  
  
  
  
  
end
