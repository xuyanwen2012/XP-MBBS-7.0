#==============================================================================
# ■ Game_Character (分割定义 1)
#------------------------------------------------------------------------------
# 　处理角色的类。本类作为 Game_Player 类与 Game_Event
# 类的超级类使用。
#==============================================================================

class EFS_Infantry < EFS_Battler
  #--------------------------------------------------------------------------
  # ● 定义实例变量
  #--------------------------------------------------------------------------

  
  
  #--------------------------------------------------------------------------
  # ● 初始化对像
  #--------------------------------------------------------------------------
  def initialize(data_id)
    super(data_id)
  end
  
  #--------------------------------------------------------------------------
  # ● 接触事件启动判定
  #--------------------------------------------------------------------------
  def check_event_trigger_touch(x, y)
    check_every_step_update(x,y)
      if not jumping? and check_ready_to_fight(@closet_enermy) # and not over_trigger?
        generate_atk if !(attack? or guard? or dead?)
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
      
      #简单描述一下，怕以后忘了
      # 如果我是枪，敌人是骑兵+一半
      # 如果我是“坚守”状态中，攻击技巧减半
      # 如果敌人是“坚守”中，敌防御技巧加倍，如果是“冲锋”敌人防御技能减半
      #atk_bonus = @move_type==2 ? @atk_skill/4 : 0
      atk_bonus = 0
      
      atk_bonus += (self.anti_cav > 0 and @target.is_cal) ? @atk_skill/2 : 0
      
      target_def_bonus = @target.move_type == 1 ? @target.def_skill : 0
      atk_bonus -= @move_type == 1 ? @atk_skill/3 : 0 
      target_def_bonus += @target.move_type == 3 ? - @target.def_skill/2 : 0
      result = rand(@atk_skill+@target.def_skill+target_def_bonus) <= @atk_skill + atk_bonus
      
      #p atk_bonus,target_def_bonus
      
      if result
        @target.guard unless @target.is_a?(EFS_Hero)
        attack
      else
        #@target.attack
        @target = @closet_enermy unless has_target
        @target.target = self unless @target.has_target
        guard
      end  
        
    #end
    
    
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
    #转向
    turn_toward_fighter(@target)
    #伤害计算过程
    damage_process unless @target.dead?
    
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
    
    temp_animation_id = Wzj::HIT_ANIMATION_ID   
    critical = false
    d = @target.direction
    shd_armor_reduce = calculate_shd_armor_reduce(d)
    #暴击？
    if rand(100) < @critical_hit 
      critical = true
      damage_reduce = 1
      @target.animation_id=Wzj::HIT_ANIMATION_ID_2 
    else
      damage_reduce = calculate_damage_reduce(d)
    end  
    
    buodong = (rand(15)-5).round
    
    #破甲伤害计算
    damage = @bro_atk
    @target.hp -=  damage*damage_reduce
    
    if @target.is_a?(EFS_Horseman)
      damage = @base_atk+@anti_cav
    else
      damage = @base_atk+@anti_inf
    end    
    #冲锋加成
    if not @rushed and @move_type == 3
    damage+= @charge_boun 
    @rushed = true
    end
    #盾牌防御
    shd_armor = 0
    if @target.guard?
    shd_armor = @target.shd_hp_max * shd_armor_reduce
    end
    armor = shd_armor + @target.armor_hp_max
    #最终伤害
    damage = [buodong+5,(damage-armor)*damage_reduce+buodong].max
    #如果对方溃逃加成伤害
    damage = 2*damage - damage/2 if @target.move_type == 4 
    #扣血 
    #如果玩家格挡住
    blocked = false
    if player_blocked
      #damage = 2*damage
      if @target.use_sp(damage)
        blocked = true
      else
        blocked = false
          r_damage = (damage - @target.sp)/2
          @target.sp -= @target.sp
          @target.hp -= r_damage 
      end  
    else  
      @target.hp -=  damage
    end  
    

    if @target.dead? #如果对手死了
      #自己涨士气
      #get_group.gain_morale(100/get_group.alive_while_starting)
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
     unless @target.heavy
       if @target.is_a?(EFS_Hero)
         @target.jump_back(1) if critical
       else
          @target.jump_back(1)
       end
     end
    #演奏SE  
    if @target.guard? and @target.direction != @direction and @target.def_se != nil
    Audio.se_play("Audio/SE/"+@target.def_se+ (rand(@target.def_se_num)+1).to_s,se_v, 100)
    else  
    Audio.se_play("Audio/SE/"+@atk_se+ (rand(@atk_se_num)+1).to_s,se_v+20, 100)
    end
  
   # Audio.se_play("Audio/SE/Footsound/man_hit ("+ (rand(20)+1).to_s+")",[se_v-20,0].max, 100)
    #如果玩家挡住了
    @target.blocked if blocked
    
    
   end  
   
   
  #--------------------------------------------------------------------------
  # ● 角色移动一步时的处理
  #--------------------------------------------------------------------------
  def increase_steps
    super
    #foot_sound_play
  end
  #--------------------------------------------------------------------------
  # ● 播放脚步声
  #--------------------------------------------------------------------------
  def foot_sound_play
    return
    Audio.se_play("Audio/SE/Footsound/footstep_"+ (rand(4)+1).to_s,se_v+100, 100) if @step_off
    # 这里只是为了每2步才播放一次脚本声
    @step_off ^= true
  end
   
   
   
   
   
   
  
  
end
