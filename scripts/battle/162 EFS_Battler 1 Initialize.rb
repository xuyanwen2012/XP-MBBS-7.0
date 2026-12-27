#==============================================================================
# ■ Game_Character (分割定义 1)
#------------------------------------------------------------------------------
# 　处理角色的类。本类作为 Game_Player 类与 Game_Event
# 类的超级类使用。
#==============================================================================

class EFS_Battler < Game_Character
  #--------------------------------------------------------------------------
  # ● 定义实例变量
  #--------------------------------------------------------------------------
  attr_accessor:hp
  attr_accessor:hp_max
  attr_accessor:is_cal
  attr_accessor:is_arc
  attr_accessor:heavy
  attr_accessor:armor_hp
  attr_accessor:shd_hp
  attr_accessor:base_atk
  attr_accessor:bro_atk
  attr_accessor:s_base_atk
  attr_accessor:s_bro_atk
  attr_accessor:atk_skill
  attr_accessor:def_skill
  attr_accessor:charge_boun
  attr_accessor:morale  
  attr_accessor:critical_hit
  
  attr_accessor:the_name
  attr_accessor:character_name
  attr_accessor:name

  attr_reader  :movement_speed
  attr_accessor:move_frequency
  attr_reader  :ammo_name
  attr_reader  :ammo_d_name
  attr_reader  :exp
  attr_accessor:ammo
  attr_reader  :ammo_max
  
  attr_reader  :team
  attr_accessor:group
  attr_reader  :anti_cav
  attr_reader  :anti_inf
  
  attr_accessor:target
  attr_accessor:result
  
  attr_accessor:move_type
  attr_accessor:leader
  attr_reader  :removed
  
  attr_reader  :goal_x
  attr_reader  :goal_y
  attr_reader  :shd_hp_max
  attr_reader  :armor_hp_max
  
  attr_reader  :label
  attr_accessor :killed
  
  attr_reader :exp
  attr_reader :price
  #attr_reader :deleteable
  
  attr_reader :def_se
  attr_reader :def_se_num
  
  attr_accessor :equips
  attr_accessor :starting_morale
  attr_reader :level_up
  attr_reader :soldier_id
  attr_reader :closet_enermy
  
  attr_reader  :base_morale
  attr_accessor :hp_counter
  attr_accessor :captain_skill
  attr_accessor :already_deal_dead
  
  
  attr_reader  :hit_by_missile
  
  
  #--------------------------------------------------------------------------
  # ● 初始化对像
  #--------------------------------------------------------------------------
  def initialize(data_id)
    super()
    @the_name =           Figter_data::THE_NAME[data_id]
    @character_name =     Figter_data::CHARACTER_NAME[data_id] 
    @basic_character_name = @character_name
    @ammo_name =          Figter_data::AMMO_NAME[data_id]
    @ammo_d_name =        Figter_data::AMMO_D_NAME[data_id]
    @atk_se =             Figter_data::ATK_SE[data_id]
    @atk_se_num =         Figter_data::ATK_SE_NUM[data_id]
    @s_atk_se =           Figter_data::S_ATK_SE[data_id]
    @s_atk_se_num =       Figter_data::S_ATK_SE_NUM[data_id] 
    @is_cal =             Figter_data::IS_CAL[data_id]
    @is_arc =             Figter_data::IS_ARC[data_id]
    @heavy =              Figter_data::HEAVY[data_id]
    @exp =                Figter_data::EXP[data_id] 
    @hp_max =             Figter_data::HP_MAX[data_id]
    @hp = @hp_max  
    @armor_hp_max =       Figter_data::AMMOR_HP[data_id] 
    @armor_hp = @armor_hp_max
    @shd_hp_max =         Figter_data::SHD_HP[data_id] 
    @shd_hp = @shd_hp_max 
    @base_atk =           Figter_data::BASE_ATK[data_id]
    @bro_atk =            Figter_data::BRO_ATK[data_id]
    @atk_skill =          Figter_data::ATK_SKILL[data_id]
    @def_skill =          Figter_data::DEF_SKILL[data_id]
    @anti_cav =           Figter_data::ANTI_CAV[data_id]
    @anti_inf =           Figter_data::ANTI_INF[data_id]
    @charge_boun =        Figter_data::CHARGE_BOUN[data_id]
    @morale =             Figter_data::MORALE[data_id]
    @atk_fr  =            Figter_data::ATK_FR[data_id]
    @atk_range =          Figter_data::ATK_RANGE[data_id] 
    @engage_range =       Figter_data::ENGAGE_RANGE[data_id]
    @movement_speed =     Figter_data::MOVEMENT_SPEED[data_id]
    @accuracy =           Figter_data::ACCURATCY[data_id]
    @live_chance  =       Figter_data::LIVE_CHANCE[data_id]
    @ammo_max  =          Figter_data::AMMO_MAX[data_id]
    @ammo=@ammo_max
    @s_base_atk =         Figter_data::S_BASE_ATK[data_id]
    @s_bro_atk =          Figter_data::S_BRO_ATK[data_id]
    
    @critical_hit =       Figter_data::CRITICAL_HIT[data_id]
    
    @label =              Figter_data::LABEL[data_id]
    
    @exp =                Figter_data::EXP[data_id]
    @price =              Figter_data::PRICE[data_id]
    @exp_need  =          Figter_data::EXP_NEED[data_id]
    @next_level =         Figter_data::NEXT_LEVEL[data_id]

    @atk_code   =         Figter_data::ATK_CODE[data_id]
    
    @fly_type =           Figter_data::S_FLY_TYPE[data_id]
    @s_pass_by_se  =      Figter_data::S_PASSBY_SE[data_id]
    @s_pass_by_se_num   = Figter_data::S_PASSBY_SE_NUM[data_id]
    @s_drop_se    =       Figter_data::S_DROP_SE[data_id]
    @s_drop_se_num   =    Figter_data::S_DROP_SE_NUM[data_id]
    
    
    @def_se =             Figter_data::DEF_SE[data_id]
    @def_se_num =         Figter_data::DEF_SE_NUM[data_id]
    @captain_skill =      Figter_data::CAPTAIN_SKILL[data_id]

    
    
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
    

    #========================
    @soldier_id = data_id
    @move_speed = @movement_speed
    @self_battler = self
    @move_type = 3 # 1 坚守 2 跟随 3 冲锋 4溃逃
    @team = 0 #一般是 1 或 2
    
    @move_frequency = 6
    #一个开关
    @already_deal_dead = false
    @action_mode = 0 # 0 1 2  
    @last_hp = @hp
    
    @closet_enermy = nil
    @dead_anime_over = false
    
    @target = nil
    @result = false
    #
    @rushed = false
    @run_away = false
    @removed = false
    
    #队伍
    @group = 0 
    #是否致死
    @killed=false
    #状态
   @states = []
   @states_counter = []
    #go throw
    for i in 1..State_data.get_num_state
      @states_counter[i] =  0
    end  
    
    #持续伤害XD
    @slip_damage_counter = 0 
    #for idk
    @goal_x = 0
    @goal_y = 0
    #震颤
    @knock_back_duration =  nil
    
    #弹幕列表
    @pop_list = []
    @pop_wait_count = 0
    
    #装备栏
    @equips = []
    for i in 1..5
      @equips[i] =  nil
    end  
    @const_states = []
    #for i in 1..Const_State_data.get_num_state
    #  @const_states[i] =  nil
   # end  
    
    
    @hp_counter = 0
    
    #开始
    @starting_morale = @morale
    @level_up = false
    
    #强制格挡
    @forced_block = false
    
    @reach_guard_position = false
    
    
    @disappear_time = Wzj::DEFAULT_BODY_DISAPPEAR_TIME
    @dead_remove_count = 0
    @deleteable = false
    
    
    
    @temp_run_away_count = 0
    @old_move_type_before_runaway = @move_type
    @no_more_temp_run = false
    
    
    @hit_by_missile = 0
    
    
    
    
    
  end
  
  
  
  
  
  #--------------------------------------------------------------------------
  # ● 获得队伍（非队伍ID）
  #--------------------------------------------------------------------------
  def get_group
    return @team == 1 ? $scene.team_groups[@group-1]: $scene.enermy_groups[@group-1] #是玩家队伍 和是敌人队伍
  end
  #--------------------------------------------------------------------------
  # ● 增加士气
  #--------------------------------------------------------------------------
  def gain_morale(num)
    @morale += num
    @morale = 100 if @morale >= 100
  end
  #--------------------------------------------------------------------------
  # ● 减少士气
  #--------------------------------------------------------------------------
  def lose_morale(num)
    @morale -= num
    @morale = 0 if @morale <=0 
  end
  
  #--------------------------------------------------------------------------
  # ● 设置队伍
  #--------------------------------------------------------------------------
  def setTeam(t)
    @team = t
  end
  def setSpawn(x,y)
    @spawn_x = x
    @spawn_y = y
  end
  def setImoprtantData(self_leader,group)
    @leader = self_leader
    @group = group
  end
  
  def set_goal_xy(x,y)
    @goal_x = x
    @goal_y = y
  end  
  
  #--------------------------------------------------------------------------
  # ● 刷新
  #--------------------------------------------------------------------------
  def refresh    
    # 初始化不透明度和合成方式
    @opacity = 255
    @blend_type = 0
    @character_name  =   Figter_data::CHARACTER_NAME[@soldier_id] 
  end
  
   #--------------------------------------------------------------------------
   # knockbacking?
   #--------------------------------------------------------------------------
   def knockbacking?
     return @knock_back_duration != nil
   end

  #--------------------------------------------------------------------------
  # ● 是否有目标
  #--------------------------------------------------------------------------
  def has_target
    return @target != nil
  end
    
  #--------------------------------------------------------------------------
  # ● 更新攻击
  #--------------------------------------------------------------------------
  def update_atk
     @anime_count += 1
  end
  #--------------------------------------------------------------------------
  # ● 更新防御
  #--------------------------------------------------------------------------
  def update_def
   @anime_count += 1
  end
  #--------------------------------------------------------------------------
  # ● 更新死亡
  #--------------------------------------------------------------------------
  def update_die
    @anime_count += 1
    @dead_remove_count += 1
   
    
    if @dead_remove_count > @disappear_time
     @deleteable = true 
    elsif @dead_remove_count > @disappear_time - 40
      self.opacity -= 175/40
    end  
      
  end  
  
  #--------------------------------------------------------------------------
  # ● 判断攻击？
  #--------------------------------------------------------------------------
  def attack?
      return (@action_mode == 1)
  end 
  #--------------------------------------------------------------------------
  # ● 判断是否遭到攻击
  #--------------------------------------------------------------------------  
  def under_attack?
    return @last_hp != @hp
  end  
  #--------------------------------------------------------------------------
  # ● 防御中判定。
  #--------------------------------------------------------------------------
  def guard?
    return (@action_mode == 2)
  end
  
  #--------------------------------------------------------------------------
  # ● 判断是否死亡
  #--------------------------------------------------------------------------
  def dead?
    return @hp<= 0
  end  
  
  #--------------------------------------------------------------------------
  # ● 待机中判定。
  #--------------------------------------------------------------------------
  def wait? #moving? or
    return !(moving? or attack? or guard? or dead?)
  end
  
  #--------------------------------------------------------------------------
  # ● 判断是否被击杀
  #--------------------------------------------------------------------------  
  def generate_killed
    if (rand(100)+1) >= @live_chance
      @killed = true
      return true
    else  
      return false
    end  
  end
  def killed?
    return @killed
  end
  #--------------------------------------------------------------------------
  # ● 行动取消。
  #--------------------------------------------------------------------------
  def action_cancel
    @action_mode = 0
    return if dead?
    @character_name = @basic_character_name
  end
  
  
  
  #--------------------------------------------------------------------------
  # ● 动画重置。
  #-------------------------------------------------------------------------- 
  def animation_reset
    @pattern = 0
    @anime_count = 0
  end
  
  #--------------------------------------------------------------------------
  # ● SE音量
  #--------------------------------------------------------------------------
  def se_v
    return 0 if @target == nil 
    return 0 if $scene.efs_story_mode
    unless $scene.player_controll
    d = ((@target.real_x - $game_player.real_x).abs + (@target.real_y - $game_player.real_y).abs)/128
    else
    d = ((@target.real_x - @leader.real_x).abs + (@target.real_y - @leader.real_y).abs)/128
    end
    v = 100 - d*4
    return 0 if v <= 0
    return v
  end   
  
  #--------------------------------------------------------------------------
  # ● 单兵战斗力计算
  #--------------------------------------------------------------------------
  def calculate_def_effective
    return 0 if dead?
    sum = 0
    sum += @hp
    sum += @armor_hp*10
    sum += @shd_hp*7.5
    sum += @def_skill*5
    return sum
  end  
  def calculate_atk_effective
    return 0 #if dead?
    
  end  
  
  #--------------------------------------------------------------------------
  # ● 加入pop up队列
  #--------------------------------------------------------------------------
  def add_to_popup_list(damage,critical,time_to_next = 1)
    temp = [damage,critical,time_to_next] #0,1,2
    @pop_list.push temp
  end
  #--------------------------------------------------------------------------
  # ● 是否要更新pop up
  #--------------------------------------------------------------------------
  def cannot_update_popup
    if @pop_list.empty? or @pop_list == [] or @pop_list == nil
    return true
    else
    return false
    end
  end
  #--------------------------------------------------------------------------
  # ● 更新pop up
  #--------------------------------------------------------------------------
  def update_popup
    return if cannot_update_popup || $scene.efs_story_mode
    @pop_wait_count += 1
    if @pop_wait_count >= @pop_list[0][2] 
      self.damage = @pop_list[0][0]
      self.critical = @pop_list[0][1]
      self.damage_pop = true
      @pop_list.delete_at(0)
      @pop_wait_count = 0
      return  
    end  
  end
  #--------------------------------------------------------------------------
  # ● 获得EXP
  #--------------------------------------------------------------------------
  def gain_exp(num)
    return if @next_level == []
    return if @level_up
    @exp += num
    if @exp >= @exp_need
      @level_up = true
      add_to_popup_list("Level up!",false,20)
    end  
  end
  #--------------------------------------------------------------------------
  # ● 显示血条
  #--------------------------------------------------------------------------
  def show_temp_hpbar
    @hp_counter = 60
  end
  
  
  
  def calculate_battle_effective
    return [(@hp+0.0)/@hp_max ,0].max
  end  
  def shaker(a,b,c)
    # 震动开始
    $game_screen.start_shake(a,b,c)
  end  
  
  
  
end
