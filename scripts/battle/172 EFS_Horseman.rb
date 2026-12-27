#==============================================================================
# ■ Game_Character (分割定义 1)
#------------------------------------------------------------------------------
# 　处理角色的类。本类作为 Game_Player 类与 Game_Event
# 类的超级类使用。
#==============================================================================

class EFS_Horseman < EFS_Battler
  #--------------------------------------------------------------------------
  # ● 定义实例变量
  #--------------------------------------------------------------------------

  
  
  #--------------------------------------------------------------------------
  # ● 初始化对像
  #--------------------------------------------------------------------------
  def initialize(data_id)
    super(data_id)
    
    @punch_wait_count = 9999
  end
  
  #--------------------------------------------------------------------------
  # ● 接触事件启动判定
  #--------------------------------------------------------------------------
  def check_event_trigger_touch(x, y)
    check_every_step_update(x,y)
      if not jumping? and check_ready_to_fight(@closet_enermy) # and not over_trigger?
        if @charged
          
          punch_enermy if not @closet_enermy.anti_cav > 5 and ( @heavy or not @closet_enermy.heavy)
          attack
        end  
        #@closet_enermy.jump_back(1) if not @closet_enermy.heavy and @charged
        @charged ^= true
        generate_atk if !(attack? or guard? or dead?)
      end
  end
    
  def punch_enermy

     @punch_wait_count+=1
     return if @punch_wait_count < 5
     @closet_enermy.move_backward
     @closet_enermy.animation_id = Wzj::PUNCH_ANIMATION
     
     @punch_wait_count = 0
     d = @closet_enermy.direction
     damage = @anti_inf
     damage_reduce = calculate_damage_reduce(d)
     @closet_enermy.hp -= @anti_inf*calculate_damage_reduce(d)
     
     
    if @closet_enermy.dead?
      #死亡处理
        @closet_enermy.dead
      #提示信息
      display_killing_msg(@closet_enermy)
      #获得经验
      gain_exp(@closet_enermy.exp)
    end  
    #如果目标是玩家控制的英雄
    if @closet_enermy.is_a?(EFS_Hero)

      shaker(5,5,15)

      $game_screen.start_flash(Color.new(255,0,0,100), 5)
      @closet_enermy.add_to_popup_list(damage.round,critical)
      #end  
    end
     
     
     
  end  
  #--------------------------------------------------------------------------
  # ● 判断是否与事件短兵相接
  #--------------------------------------------------------------------------   
  def check_ready_to_fight(fighter)
    return false if fighter == nil
    return (fighter.x - @x).abs + (fighter.y - @y).abs == 1
  end
  
  #--------------------------------------------------------------------------
  # ● 生成攻击与被攻击
  #--------------------------------------------------------------------------
  def generate_atk
      @target = @closet_enermy unless has_target
      @closet_enermy.target = self unless @target.has_target
      
      atk_bonus = 0
      target_def_bonus = 0
      atk_bonus -= @move_type == 1 ? @atk_skill/3 : 0 
      target_def_bonus += @target.move_type == 3 ? - @target.def_skill/2 : 0
      
      atk_bonus -= @target.anti_cav > 0 ? @atk_skill/2 : 0 
      
      
      result = rand(@atk_skill+@target.def_skill+target_def_bonus) <= @atk_skill + atk_bonus
      
      #target_def_bonus += @target.anti_cav > 0 ? target_def_bonus*3/2 : 0
      
      
      
      if result
        @target.guard unless @target.is_a?(EFS_Hero)
        attack
      else
        #@target.attack
        guard
      end  
        
    
    
  end
  
#------------------------------------------------------------------ --------
  # ● 攻击
  #--------------------------------------------------------------------------
  def attack 
    if wait?
      t = @target == nil ? @closet_enermy : @target
      turn_toward_fighter(t)
      animation_reset
      @action_mode = 1 
      @character_name = @basic_character_name + "-atk-"+(rand(3)+1).to_s 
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
      @character_name = @basic_character_name + "-def" if not @is_arc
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
    #转向
    turn_toward_fighter(@target)
    #伤害计算过程
    damage_process unless (@target.dead? or @target.removed)
    #行动取消
    action_cancel
    #目标取消
    @target = nil
  end  
  #--------------------------------------------------------------------------
  # ● 伤害计算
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
      critical = true
      @target.animation_id=Wzj::HIT_ANIMATION_ID_2 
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
    armor = shd_armor + @target.armor_hp_max
    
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
      #死亡处理
        @target.dead
      #提示信息
      display_killing_msg
      #获得经验
      gain_exp(@target.exp)
    end  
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
    #闪烁动画
     @target.animation_id=temp_animation_id
     #target不是重量级单位时
     unless @target.heavy
       if @target.is_a?(EFS_Hero)
         @target.jump_back(1) if critical
       else
          @target.jump_back(1) unless (@target.anti_cav > 5 and @target.move_type == 1)
       end
     end
    #演奏SE  
    if @target.guard? and @target.direction != @direction and @target.def_se != nil
    Audio.se_play("Audio/SE/"+@target.def_se+ (rand(@target.def_se_num)+1).to_s,se_v, 100)
    else  
    Audio.se_play("Audio/SE/"+@atk_se+ (rand(@atk_se_num)+1).to_s,se_v+20, 100)
    end
    #如果玩家挡住了
    @target.blocked if blocked
     
   end  
   
   
   
   
=begin
 #-------------------------------------------------------------------------- 
 # ● 移动类型 : 接近事件 
 #-------------------------------------------------------------------------- 
 def move_type_toward_event(event, ai = 6) 
   # 指定自身的情况下不执行动作 
   if event == self or event ==nil
     return 
   end 
   # 随机 0～5 的分支 
   case rand(ai) 
   when 0..3  # 接近主角 
     move_toward_event(event) 
     move_forward
   when 4  # 随机 
     move_random if not self.moving?
     move_forward
   when 5
     move_forward
     move_forward
   end 
 end 
=end

 #-------------------------------------------------------------------------- 
 # ● 移动类型 : 接近事件 
 #-------------------------------------------------------------------------- 
 def move_type_toward_event(event, ai = 6) 
   # 指定自身的情况下不执行动作 
   if event == self or event ==nil
     return 
   end 
   # 随机 0～5 的分支 
=begin
   
   case rand(ai) 
   when 0..3  # 接近主角 
     move_toward_event(event) 
   when 4  # 随机 
     move_random if not self.moving?
   when 5  # 前进一步 
     move_forward 
   end 
=end
     d = self.direction
     x_plus = (d == 4 ? -1 : d == 6 ? 1 : 0)
     y_plus = (d == 8 ? -1 : d == 2 ? 1 : 0)
    if passable?(@x+x_plus, @y+y_plus, d)
       move_toward_event(event)
       (rand(1)+1).times{|n| move_forward }
    else
       move_random
       (rand(1)+2).times{|n| move_forward } 
       
    end  




 end 
  #--------------------------------------------------------------------------
  # ● 死亡处理
  #--------------------------------------------------------------------------
  def dead
      super
      #Audio.se_play("Audio/SE/horse_die_0"+ (rand(8)+1).to_s,se_v+20, 100)   
  end  
  
   
  #--------------------------------------------------------------------------
  # ● 角色移动一步时的处理
  #--------------------------------------------------------------------------
  def increase_steps
    super
    foot_sound_play
  end
  #--------------------------------------------------------------------------
  # ● 播放脚步声
  #--------------------------------------------------------------------------
  def foot_sound_play
    if @step_off
    #Audio.se_play("Audio/SE/horse_gallop_"+ (rand(7)+1).to_s,se_v, 100) 
    end
    # 这里只是为了每2步才播放一次脚本声
    @step_off ^= true
  end
   
   
   
   
  
  
end
