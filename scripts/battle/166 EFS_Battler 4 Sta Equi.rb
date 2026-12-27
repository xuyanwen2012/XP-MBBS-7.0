#==============================================================================
# ■ Game_Character (分割定义 4)
#------------------------------------------------------------------------------
# 　处理角色的类。本类作为 Game_Player 类与 Game_Event
# 类的超级类使用。
#==============================================================================

class EFS_Battler < Game_Character
  
  #--------------------------------------------------------------------------
  # ● 状态 (添加、删除)
  #--------------------------------------------------------------------------      
  def add_state(data_id)
    return if @states.include?(data_id)
    @states.push data_id
    self.animation_id = State_data::ANIMATION[data_id] if State_data::ANIMATION[data_id]!=nil
    @states_counter[data_id] = State_data::TIME[data_id]
    #刷新
    recalculate
  end  
  def remove_state(data_id)
    if data_id.is_a?(Array)
      return if data_id == []
      data_id.each do|i|
      @states.delete(i)
      end
      self.animation_id = 135
    else
      return unless @states.include?(data_id)
      @states.delete(data_id)
      self.animation_id = 135
    end  
      
    recalculate
  end  
  def remove_all_state
    @states = []
    self.animation_id = 135
    recalculate
  end  
  #--------------------------------------------------------------------------
  # ● 获取移动速度
  #--------------------------------------------------------------------------
  def get_speed
    #n = Figter_data::MOVEMENT_SPEED[@soldier_id]
    n = @base_move_speed
    for i in @states
      #p State_data::MOVEMENT_SPEED[i]
      n *= State_data::MOVEMENT_SPEED[i] / 100.0
    end
    #n = [[n, 1].max, 999999].min
    return n
  end
  #--------------------------------------------------------------------------
  # ● 获取精确度
  #--------------------------------------------------------------------------
  def get_accuratcy
    #n = Figter_data::ACCURATCY[@soldier_id]
    n = @base_accuracy
    for i in @states
      n *= State_data::ACCURATCY[i] / 100.0
    end
    #n = [[Integer(n), 1].max, 999999].min
    return n
  end  
  #--------------------------------------------------------------------------
  # ● 获取熟练度
  #--------------------------------------------------------------------------
  def get_atk_skill
    n = Figter_data::ATK_SKILL[@soldier_id]
    for i in @states
      n *= State_data::ATK_SKILL[i] / 100.0
    end
    #n = [[Integer(n), 1].max, 999999].min
    return n
  end   
  def get_def_skill
    n = Figter_data::DEF_SKILL[@soldier_id]
    for i in @states
      n *= State_data::DEF_SKILL[i] / 100.0
    end
    #n = [[Integer(n), 1].max, 999999].min
    return n
  end   
  #--------------------------------------------------------------------------
  # ● 获取攻击力
  #--------------------------------------------------------------------------
   def get_base_atk
    #n = Figter_data::BASE_ATK[@soldier_id]
    n = @base_base_atk
    for i in @states
      n *= State_data::BASE_ATK[i] / 100.0
    end
    #n = [[n, 1].max, 999999].min
    return n
  end
   def get_s_base_atk
    #n = Figter_data::S_BASE_ATK[@soldier_id]
     n = @base_s_base_atk
    for i in @states
      n *= State_data::S_BASE_ATK[i] / 100.0
    end
    #n = [[n, 1].max, 999999].min
    return n
  end  
   def get_bro_atk
    #n = Figter_data::BASE_ATK[@soldier_id]
     n = @base_bro_atk
    for i in @states
      n *= State_data::BASE_ATK[i] / 100.0
    end
    #n = [[n, 1].max, 999999].min
    return n
  end
   def get_s_bro_atk
     n = @base_s_bro_atk
    #n = Figter_data::S_BRO_ATK[@soldier_id]
    for i in @states
      n *= State_data::S_BRO_ATK[i] / 100.0
    end
   # n = [[n, 1].max, 999999].min
    return n
  end    
  
  #--------------------------------------------------------------------------
  # ● 获取攻击频率
  #--------------------------------------------------------------------------
  def get_atk_fr
   #n = Figter_data::ATK_FR[@soldier_id]
   n = @base_atk_fr
    for i in @states
      n *= State_data::ATK_FR[i] / 100.0
    end
   # n = [[Integer(n), 1].max, 999999].min
    return n
  end   
  #--------------------------------------------------------------------------
  # ● 获取护甲
  #--------------------------------------------------------------------------
  def get_armor_hp
    #n = Figter_data::AMMOR_HP[@soldier_id]
    n = @base_armor_hp
    for i in @states
      n *= State_data::AMMOR_HP[i] / 100.0
    end
  # n = [[Integer(n), 1].max, 999999].min
    return n
  end    
  def get_shd_hp
    #n = Figter_data::SHD_HP[@soldier_id]
    n = @base_shd_hp
    for i in @states
      n *= State_data::SHD_HP[i] / 100.0
    end
  #  n = [[Integer(n), 1].max, 999999].min
    return n
  end       
  #--------------------------------------------------------------------------
  # ● 获取射程
  #--------------------------------------------------------------------------
  def get_engage_range
    #n = Figter_data::ENGAGE_RANGE[@soldier_id]
    n = @base_engage_range
    for i in @states
    n *= State_data::ENGAGE_RANGE[i] / 100.0
    end
   n = [Integer(n), 1].max
    return n  
  end  
  #--------------------------------------------------------------------------
  # ● 获取加成
  #--------------------------------------------------------------------------
  def get_anti_cav
    #n = Figter_data::ANTI_CAV[@soldier_id]
    n = @base_anti_cav
    for i in @states
    n *= State_data::ANTI_CAV[i] / 100.0
    end
   # n = [[Integer(n), 1].max, 999999].min
    return n  
  end  
  def get_anti_inf
    #n = Figter_data::ANTI_INF[@soldier_id]
    n = @base_anti_inf
    for i in @states
    n *= State_data::ANTI_INF[i] / 100.0
    end
   # n = [[Integer(n), 1].max, 999999].min
    return n  
  end  
  def get_morale
    n = @base_morale
    #n = Figter_data::MORALE[@soldier_id]
    for i in @states
    n *= State_data::MORALE[i] / 100.0
    end
    n = [[Integer(n), 0].max, 100].min
    return n  
  end  
  
  #--------------------------------------------------------------------------
  # ● 判断状态 [连续伤害]
  #--------------------------------------------------------------------------
  def slip_damage?
    for i in @states
      if State_data::SLIP_DAMAGE[i]
        return true
      end
    end
    return false
  end
  
  #--------------------------------------------------------------------------
  # ● 应用连续伤害效果
  #--------------------------------------------------------------------------
  def slip_damage_effect
    # 设置伤害
    damage = @hp_max / 10
    # 分散
    if damage.abs > 0
      amp = [damage.abs * 15 / 100, 1].max
      damage += rand(amp+1) + rand(amp+1) - amp
    end
    # HP 的伤害减法运算
    self.hp -= damage
    self.animation_id=Wzj::HIT_ANIMATION_ID   
    (dead;$scene.display_nature_killing_msg(self,nil)) if dead?
    # 过程结束
    return true
  end
  
  
  def check_slip_damage
    return if dead? or @removed
    if hp > 0 and slip_damage?
      if @slip_damage_counter >= Wzj::SLIP_DAMAGE_TIME
      slip_damage_effect
      @slip_damage_counter=0
      else
      @slip_damage_counter+=1
      end
    end    
  end  
  
  
  #--------------------------------------------------------------------------
  # ● 更新
  #--------------------------------------------------------------------------  
  def update_states
    return if dead? or @removed

    
   for i in @states
     next if @states_counter[i] == nil 
     @states_counter[i] -= 1
     if @states_counter[i] <= 0
       @states_counter[i] =  0
       remove_state(i)
     end  
   end
   
   
   
  end  
  

  #--------------------------------------------------------------------------
  # ● 重新计算
  #--------------------------------------------------------------------------  
  
  def recalculate
    @armor_hp =           get_armor_hp.truncate 
    @shd_hp =             get_shd_hp.truncate 
    @base_atk =           get_base_atk.truncate 
    @bro_atk =            get_bro_atk.truncate 
    @atk_skill =          get_atk_skill.truncate 
    @def_skill =          get_def_skill.truncate 
    @anti_cav =           get_anti_cav.truncate 
    @anti_inf =           get_anti_inf.truncate 
    @morale =             get_morale.truncate 
    @atk_fr  =            get_atk_fr.truncate 
    @engage_range =       get_engage_range.truncate 
    @move_speed  =        get_speed
    @accuracy =           get_accuratcy.truncate 
    @s_base_atk =         get_s_base_atk.truncate 
    @s_bro_atk =          get_s_bro_atk.truncate 
    
    @critical_hit = @base_critical_hit
    @live_chance = @base_live_chance
    @ammo_max = @base_ammo_max
    
  end
=begin
    @base_armor_hp = @armor_hp
    @base_shd_hp = @shd_hp
    @base_base_atk = @base_atk
    @base_bro_atk = @bro_atk
    @base_anti_cav = @anti_cav
    @base_anti_inf = @anti_inf
    @base_atk_fr = @atk_fr
    @base_engage_range = @engage_range
    @base_move_speed = @move_speed
    @base_accuracy = @accuracy
    @base_s_base_atk = @s_base_atk
    @base_s_bro_atk = @s_bro_atk
    @base_live_chance = @live_chance
    @base_critical_hit = @critical_hit
    @base_ammo_max = @ammo_max
    @base_morale = @morale
=end
  
#==============================================================================
# ■ Game_Character (分割定义 4.5)
#------------------------------------------------------------------------------
# 　处理角色的类。本类作为 Game_Player 类与 Game_Event
# 类的超级类使用。
#==============================================================================
  
  #--------------------------------------------------------------------------
  # ● 装备 (添加、删除)
  #--------------------------------------------------------------------------      
  def equip(data_id)
    type = Equips_data::TYPE[data_id]
    limit = Equips_data::LIMIT[data_id]
    return if limit != nil and limit.include?(@soldier_id)
    return if @equips.include?(data_id)
    disequip(type) if get_equip_at(type) != nil
    
    @equips[type] = data_id
    
    #刷新
    
    #Equips_data::TYPE[data_id]
  end  
  def get_equip_at(index)
    return @equips[index]
  end  
  def disequip(data_id)
    @equips.delete(data_id)
    #$game_party.add(i)
  end  
  def disequip_at(i)
    @equips.delete_at(i)
    #$game_party.add(i)
  end  
  #--------------------------------------------------------------------------
  # ● 加成 (添加、删除)
  #--------------------------------------------------------------------------      
  def add_const_state(data_id)
    return if @const_states.include?(data_id)
    @const_states.push data_id
    #刷新
  end  
  def remove_const_state(data_id)
    return unless @const_states.include?(data_id)
    @const_states.delete(data_id)
  end  
  def remove_all_const_state
    @const_states = []

  end  
  #--------------------------------------------------------------------------
  # ● 计算战斗加成
  #-------------------------------------------------------------------------- 
  def calculate_equips
    @base_armor_hp =           get_equips_armor.truncate 
    @base_shd_hp =             get_equips_shed.truncate 
    @base_base_atk =           get_equips_base_atk.truncate 
    @base_bro_atk =            get_equips_bro_atk.truncate 
    @base_anti_cav =           get_equips_anti_cav.truncate 
    @base_anti_inf =           get_equips_anti_inf.truncate 
    @base_atk_fr  =            get_equips_atk_fr.truncate 
    @base_engage_range =       get_equips_range.truncate 
    @base_move_speed  =        get_equips_speed 
    @base_accuracy =           get_equips_acc.truncate 
    @base_s_base_atk =         get_equips_s_base_atk.truncate 
    @base_s_bro_atk =          get_equips_s_bro_atk.truncate 
    @base_live_chance =        get_equips_live.truncate 
    @base_critical_hit =       get_equips_critical.truncate 
    @base_ammo_max =           get_equips_ammo.truncate 
    @base_morale =             get_equips_morle.truncate 
  end
  #--------------------------------------------------------------------------
  # ● 计算战斗加成
  #-------------------------------------------------------------------------- 
  def calculate_const_state
    @base_armor_hp =           get_equips_armor(true).truncate 
    @base_shd_hp =             get_equips_shed(true).truncate 
    @base_base_atk =           get_equips_base_atk(true).truncate 
    @base_bro_atk =            get_equips_bro_atk(true).truncate 
    @base_anti_cav =           get_equips_anti_cav(true).truncate 
    @base_anti_inf =           get_equips_anti_inf(true).truncate 
    @base_atk_fr  =            get_equips_atk_fr(true).truncate 
    @base_engage_range =       get_equips_range(true).truncate 
    @base_move_speed  =        get_equips_speed(true) 
    @base_accuracy =           get_equips_acc(true).truncate 
    @base_s_base_atk =         get_equips_s_base_atk(true).truncate 
    @base_s_bro_atk =          get_equips_s_bro_atk(true).truncate 
    @base_live_chance =        get_equips_live(true).truncate 
    @base_critical_hit =       get_equips_critical(true).truncate 
    @base_ammo_max =           get_equips_ammo(true).truncate 
    @base_morale =             get_equips_morle(true).truncate 
  end
  
  #--------------------------------------------------------------------------
  # ● 获取=(装备/const状态)加成
  #--------------------------------------------------------------------------
  def get_equips_speed(const = false)
    n = Figter_data::MOVEMENT_SPEED[@soldier_id]
    unless const
      n = @base_move_speed
    for i in @equips
      next if i == nil
      n += Equips_data::MOVEMENT_SPEED[i] 
    end
    else
    for i in @const_states
      next if i == nil
      n *= Const_State_data::MOVEMENT_SPEED[i] / 100.0
    end
    end
    n = [[n, 1].max, 999999].min
    return n
  end
  def get_equips_armor(const = false)
    n = Figter_data::AMMOR_HP[@soldier_id]
    unless const
      n = @base_armor_hp
    for i in @equips
            next if i == nil
      n += Equips_data::AMMOR_HP[i]
    end
    else
    for i in @const_states
      next if i == nil
      n *= Const_State_data::AMMOR_HP[i] / 100.0
    end
    end    
    n = [[Integer(n), 1].max, 999999].min
    return n
  end
  def get_equips_shed(const = false)
    n = Figter_data::SHD_HP[@soldier_id]
    unless const
      n = @base_shd_hp
    for i in @equips
            next if i == nil
      n += Equips_data::SHD_HP[i]
    end
    else
    for i in @const_states
      next if i == nil
      n *= Const_State_data::SHD_HP[i] / 100.0
    end
    end    
    n = [[Integer(n), 1].max, 999999].min
    return n
  end
  def get_equips_live(const = false)
    n = Figter_data::LIVE_CHANCE[@soldier_id]
    unless const
      n = @base_live_chance
    for i in @equips
            next if i == nil
      n += Equips_data::LIVE_CHANCE[i]
    end
    else
    for i in @const_states
      next if i == nil
      n *= Const_State_data::LIVE_CHANCE[i] / 100.0
    end
    end    
    n = [[Integer(n), 0].max, 100].min
    return n
  end
  def get_equips_acc(const = false)
    n = Figter_data::ACCURATCY[@soldier_id]
    unless const
      n = @base_accuracy
    for i in @equips
            next if i == nil
      n += Equips_data::ACCURATCY[i]
    end
    else
    for i in @const_states
      next if i == nil
      n *= Const_State_data::ACCURATCY[i] / 100.0
    end
    end    
    n = [[Integer(n), 1].max, 999999].min
    return n
  end
  def get_equips_critical(const = false)
    n = Figter_data::CRITICAL_HIT[@soldier_id]
    unless const
      n = @base_critical_hit
    for i in @equips
            next if i == nil
      n += Equips_data::CRITICAL[i]
    end
    else
    for i in @const_states
      next if i == nil
      n *= Const_State_data::CRITICAL[i] / 100.0
    end
    end    
    n = [[Integer(n), 1].max, 999999].min
    return n
  end  
  def get_equips_base_atk(const = false)
    n = Figter_data::BASE_ATK[@soldier_id]
    unless const
      n = @base_base_atk
    for i in @equips
            next if i == nil
      n += Equips_data::BASE_ATK[i]
    end
    else
    for i in @const_states
      next if i == nil
      n *= Const_State_data::BASE_ATK[i] / 100.0
    end
    end    
    n = [[Integer(n), 1].max, 999999].min
    return n
  end  
  def get_equips_bro_atk(const = false)
    n = Figter_data::BRO_ATK[@soldier_id]
    unless const
      n = @base_bro_atk
    for i in @equips
            next if i == nil
      n += Equips_data::BRO_ATK[i]
    end
    else
    for i in @const_states
      next if i == nil
      n *= Const_State_data::BRO_ATK[i] / 100.0
    end
    end    
    n = [[Integer(n), 1].max, 999999].min
    return n
  end  
  def get_equips_s_base_atk(const = false)
    n = Figter_data::S_BASE_ATK[@soldier_id]
    unless const
      n = @base_s_base_atk
    for i in @equips
            next if i == nil
      n += Equips_data::S_BASE_ATK[i]
    end
    else
    for i in @const_states
      next if i == nil
      n *= Const_State_data::S_BASE_ATK[i] / 100.0
    end
    end    
    n = [[Integer(n), 1].max, 999999].min
    return n
  end  
  def get_equips_s_bro_atk(const = false)
    n = Figter_data::S_BRO_ATK[@soldier_id]
    unless const
      n = @base_s_bro_atk
    for i in @equips
            next if i == nil
      n += Equips_data::S_BRO_ATK[i]
    end
    else
    for i in @const_states
      next if i == nil
      n *= Const_State_data::S_BRO_ATK[i] / 100.0
    end
    end    
    n = [[Integer(n), 1].max, 999999].min
    return n
  end  
  def get_equips_anti_cav(const = false)
    n = Figter_data::ANTI_CAV[@soldier_id]
    unless const
      n = @base_anti_cav
    for i in @equips
            next if i == nil
      n += Equips_data::ANTI_CAV[i]
    end
    else
    for i in @const_states
      next if i == nil
      n *= Const_State_data::ANTI_CAV[i] / 100.0
    end
    end    
    n = [[Integer(n), 1].max, 999999].min
    return n
  end  
  def get_equips_anti_inf(const = false)
    n = Figter_data::ANTI_INF[@soldier_id]
    unless const
      n = @base_anti_inf
    for i in @equips
            next if i == nil
      n += Equips_data::ANTI_INF[i]
    end
    else
    for i in @const_states
      next if i == nil
      n *= Const_State_data::ANTI_INF[i] / 100.0
    end
    end    
    n = [[Integer(n), 1].max, 999999].min
    return n
  end    
  def get_equips_atk_fr(const = false)
    n = Figter_data::ATK_FR[@soldier_id]
    unless const
      n = @base_atk_fr
    for i in @equips
            next if i == nil
      n += Equips_data::ATK_FR[i]
    end
    else
    for i in @const_states
      next if i == nil
      n *= Const_State_data::ATK_FR[i] / 100.0
    end
    end    
    n = [[Integer(n), 1].max, 999999].min
    return n
  end  
  def get_equips_ammo(const = false)
    n = Figter_data::AMMO_MAX[@soldier_id]
    unless const
      n = @base_ammo_max
    for i in @equips
      next if i == nil
      n += Equips_data::AMMO_MAX[i]
    end
    else
    for i in @const_states
      next if i == nil
      n *= Const_State_data::AMMO_MAX[i] / 100.0
    end
    end    
    n = [[Integer(n), 0].max, 999999].min
    return n
  end  
  def get_equips_range(const = false)
    n = Figter_data::ENGAGE_RANGE[@soldier_id]
    unless const
      n = @base_engage_range
    for i in @equips
            next if i == nil
      n += Equips_data::ENGAGE_RANGE[i]
    end
    else
    for i in @const_states
      next if i == nil
      n *= Const_State_data::ENGAGE_RANGE[i] / 100.0
    end
    end    
    n = [[Integer(n), 1].max, 999999].min
    return n
  end  
  def get_equips_morle(const = false)
    n = Figter_data::MORALE[@soldier_id]
    unless const
      n = @base_morale
    for i in @equips
            next if i == nil
      n += Equips_data::MORALE[i]
    end
    else
    for i in @const_states
      next if i == nil
      n *= Const_State_data::MORALE[i] / 100.0
    end
    end    
    n = [[Integer(n), 0].max, 100].min
    return n
  end 
=begin
@data_id = 1
ICON[@data_id] = "icon_1280"
NAME[@data_id] = "测试盾"
DISCRIPTION[@data_id] = "测试用的盾，非常坚固，非常"
PRICE[@data_id] = 999
#类型：   1.甲 2.盾 3.近战武器  4.远程武器 5.马
TYPE[@data_id] =  2         
#限制：只有特定兵种才能装，nil都能装
LIMIT[@data_id] = nil

#防具类， 都是加成
AMMOR_HP[@data_id] = 0 
SHD_HP[@data_id] = 45
LIVE_CHANCE[@data_id] = 0
MOVEMENT_SPEED[@data_id] = 0

ACCURATCY[@data_id] = 0
CRITICAL[@data_id] = 0

BASE_ATK[@data_id] = 0
BRO_ATK[@data_id] = 0
S_BASE_ATK[@data_id] = 0 
S_BRO_ATK[@data_id] = 0
ANTI_CAV[@data_id] = 0
ANTI_INF[@data_id] = 0

ATK_FR[@data_id] = 0

ENGAGE_RANGE[@data_id] = 0 
ACCURACY[@data_id] = 0
AMMO_MAX[@data_id] = 0  
  
  
  
  
  
  
  
  
  
  
  
  
  
=end  
  
  
  
  
  
  
  
  
  
#--------------------------------------------------------------------------
end # The End of this page. 
#--------------------------------------------------------------------------
