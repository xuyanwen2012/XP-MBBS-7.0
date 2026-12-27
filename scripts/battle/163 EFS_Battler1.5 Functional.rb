#==============================================================================
# ■ Game_Character (分割定义 1)
#------------------------------------------------------------------------------
# 　处理角色的类。本类作为 Game_Player 类与 Game_Event
# 类的超级类使用。
#==============================================================================

class EFS_Battler < Game_Character
  
  #--------------------------------------------------------------------------
  # ● 战前恢复。 必须执行必须执行必须执行必须执行必须执行必须执行必须执行
  #--------------------------------------------------------------------------
  def refill
    @deleteable = false
    
    
    @through = false
    @removed = false
    @move_frequency = 6
    @rushed = false
    #@ammo_max  =          Figter_data::AMMO_MAX[@soldier_id]
    #@ammo=@ammo_max

    
    #清空状态
    remove_all_state
    
    #初始士气
    @starting_morale = @morale
    #计算加成
    calculate_const_state   
    #计算装备加成
    calculate_equips      
    #计算状态加成
    recalculate
 
    @hp+= Integer(@hp_max/10.0)   
    @hp = [@hp,@hp_max].min
    @ammo_max  =          @base_ammo_max
    @ammo+= @ammo_max/2
    @ammo = [[@ammo_max,@ammo].min,1].max
    
    
    @no_more_temp_run = false
    @temp_run_away_count = 0
    @hit_by_missile = 0
    
    
    #p @const_states


  end
  #--------------------------------------------------------------------------
  # ● 寻找最近的敌人-------------
  #-------------------------------------------------------------
  def find_closest_enermy
    #=======================
      least = 999999
      least_target = nil
      for f in $game_map.fighters.values
      next if f.team == @team
      next if f.dead? or f.removed
      d = (@x - f.x).abs + (@y - f.y).abs
       if d <  least
         least = d
         least_target = f
       end  
     end
     return least_target
   end
   
   def heal(amount)
     if dead?
       @hp = 0
     end
     @hp += amount
     @hp = [@hp,@hp_max].min
     
       
   end
   
  #--------------------------------------------------------------------------
  # ● 死亡处理
  #--------------------------------------------------------------------------
  def dead
      return if @already_deal_dead
      @movement_speed = 5
      generate_killed
      #get_group.lose_morale(100/get_group.alive_while_starting)
      get_group.one_get_killed
      drop_blood if killed?
      action_cancel
      animation_reset
      @character_name = @basic_character_name + "-die"
      @deadbody = true
      @through = true
      @opacity = 175
      @shoot_count = 0
      @stop_count=0
      if @heavy
      Audio.se_play("Audio/SE/bodyfall_armour_0"+ (rand(6)+1).to_s,se_v+10, 100)
      else
      Audio.se_play("Audio/SE/bodyfall_0"+ (rand(1)+1).to_s,se_v+10, 100) 
      end  
      Audio.se_play("Audio/SE/Footsound/man_death ("+ (rand(15)+1).to_s+")",se_v, 100)
      @already_deal_dead = true
      
    #判断是否胜利！
    if @team == 1
    $scene.check_losing    
    else
    $scene.check_winning
    end
      
    
  end  
    
  #--------------------------------------------------------------------------
  # ● 显示击杀与被击杀
  #--------------------------------------------------------------------------
  def display_killing_msg(target = @target)
    return if target==nil
    if self.team == 1 #我军
      if target.dead?
        if target.killed? 
          Notification.font.color =  Wzj::T_K_E_COLOR
          Notification.post(self.the_name+"击杀了"+target.the_name) 
          Notification.font.color = Wzj::NORMAL_COLOR
        else
          Notification.font.color =  Wzj::T_B_E_COLOR
          Notification.post(self.the_name+"打昏了"+target.the_name)
          Notification.font.color = Wzj::NORMAL_COLOR
        end
      end
    else #敌军
      if target.dead?
        if target.killed? 
          Notification.font.color =  Wzj::E_K_T_COLOR
          Notification.post(target.the_name+"被"+self.the_name+"击杀了") 
          Notification.font.color = Wzj::NORMAL_COLOR
        else
         Notification.font.color =  Wzj::E_B_T_COLOR
         Notification.post(target.the_name+"被"+self.the_name+"打昏了") 
         Notification.font.color = Wzj::NORMAL_COLOR
        end
      end
      
    end  
  end
  
  #--------------------------------------------------------------------------
  # ● 计算盾牌减伤
  #--------------------------------------------------------------------------
  def calculate_shd_armor_reduce(d)
    #return 1
      case @direction
      when 2
        shd_armor_reduce = (d == 8 ? 1 : d == 4 ? 0.5 : d == 6 ? 0.5 : 0)
      when 4
        shd_armor_reduce = (d == 6 ? 1 : d == 2 ? 0.5 : d == 8 ? 0.5 : 0)
      when 6
        shd_armor_reduce = (d == 4 ? 1 : d == 2 ? 0.5 : d == 8 ? 0.5 : 0)      
      when 8
        shd_armor_reduce = (d == 2 ? 1 : d == 4 ? 0.5 : d == 6 ? 0.5 : 0)
      end  
      return shd_armor_reduce
  end
  #--------------------------------------------------------------------------
  # ● 计算减伤
  #--------------------------------------------------------------------------    
  def calculate_damage_reduce(d)
    #return 1
      case @direction
      when 2
        damage_reduce = (d == 8 ? 0.5 : d == 4 ? 0.75 : d == 6 ? 0.75 : 1)
      when 4
        damage_reduce = (d == 6 ? 0.5 : d == 2 ? 0.75 : d == 8 ? 0.75 : 1)
      when 6
        damage_reduce = (d == 4 ? 0.5 : d == 2 ? 0.75 : d == 8 ? 0.75 : 1)      
      when 8
        damage_reduce = (d == 2 ? 0.5 : d == 4 ? 0.75 : d == 6 ? 0.75 : 1)
      end  
      return damage_reduce
  end
    
  
  def check_fighter_distance(fighter)
  return 999999 if fighter == nil
  return ((fighter.real_x - @real_x).abs + (fighter.real_y - @real_y).abs)/128
  end  
  #--------------------------------------------------------------------------
  # ● 尝试躲避
  #--------------------------------------------------------------------------
  def try_dodge
    return if self.dead?
    return if self.is_a?(EFS_Missile_Infantry) or self.is_a?(EFS_Hero) or self.is_a?(EFS_Missile_Horse)
    return if attack? or guard?
    #p rand(100),@def_skill,rand(100) < @def_skill
    if rand(101) < @def_skill
       force_block
    end
    
    
   end
   
   
   def force_block
      @forced_block = true
      animation_reset
      @action_mode = 2
      @character_name = @basic_character_name + "-def" 
   end
   
  #--------------------------------------------------------------------------
  # ● 收到伤害
  #--------------------------------------------------------------------------
   def recieve_damage(damage)
    @hp -=  damage
    if dead? #如果对手死了
      generate_killed
    if @heavy
      Audio.se_play("Audio/SE/bodyfall_armour_0"+ (rand(6)+1).to_s,80, 100)
      else
      Audio.se_play("Audio/SE/bodyfall_0"+ (rand(1)+1).to_s,80, 100) 
      end  
      Audio.se_play("Audio/SE/Footsound/man_death ("+ (rand(15)+1).to_s+")",80, 100)
      #generate+
      #提示信息
      $scene.display_nature_killing_msg(self,nil)
    end  
   end
   
   
  #--------------------------------------------------------------------------
  # ● 被远程打击
  #--------------------------------------------------------------------------
   def set_level_hit_by_missile(level = 1)
     @hit_by_missile += level
   end
   def reduce_level_hit_by_missile(level = 1)
     @hit_by_missile -= level
     @hit_by_missile = 0 if @hit_by_missile < 0
     
   end
   
   
   
   
  
end
