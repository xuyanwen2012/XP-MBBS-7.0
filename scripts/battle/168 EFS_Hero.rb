#==============================================================================
# ■ Game_Character (分割定义 1)
#------------------------------------------------------------------------------
# 　处理角色的类。本类作为 Game_Player 类与 Game_Event
# 类的超级类使用。
#==============================================================================

class EFS_Hero < EFS_Battler
  CENTER_X = (320 - 16) * 4   # 画面中央的 X 坐标 * 4
  CENTER_Y = (240 - 16) * 4   # 画面中央的 Y 坐标 * 4  
  
  ATK_RIGHT_XY = [[1,0],[2,0],[1,1],[1,-1]]
  ATK_LEFT_XY = [[-1,0],[-2,0],[-1,-1],[-1,1]]
  ATK_UP_XY = [[0,-1],[0,-2],[-1,-1],[1,-1]]
  ATK_DOWN_XY = [[0,1],[0,2],[1,1],[-1,1]]
  
  #远程兵种偏设计偏差度休整
  WIDE = 1
  #--------------------------------------------------------------------------
  # ● 定义实例变量
  #--------------------------------------------------------------------------
  attr_accessor :shd
  attr_reader   :basic_character_name
  attr_accessor :sp
  attr_accessor :sp_max
  attr_accessor :acc_value
  attr_accessor :guard_value
  attr_accessor :acc_cost
  attr_accessor :jump_cost
  attr_accessor :big_jump_cost
  attr_accessor :sp_regained
  attr_accessor :atk_cost
  attr_accessor :accuracy
  
  attr_reader   :hero_get_hit_se
  attr_reader   :hero_get_hit_se_num
  #--------------------------------------------------------------------------
  # ● 初始化对像
  #--------------------------------------------------------------------------
  def initialize(data_id)
    super(data_id)
    @shd = false
    @sp_max  =          Figter_data::SP_MAX[data_id]
    @sp = @sp_max 
    @acc_value =        Figter_data::ACC_VALUE[data_id]
    @guard_value =      Figter_data::GUARD_VALUE[data_id]
    @acc_cost =         Figter_data::ACC_COST_SP[data_id]
    @jump_cost =        Figter_data::JUMP_COST_SP[data_id]
    @big_jump_cost =    Figter_data::BIG_JUMP_COST_SP[data_id]
    @sp_regained =      Figter_data::SP_REGAINED[data_id]
    @atk_cost =         Figter_data::ATK_COST_SP[data_id] 
     @is_arc =          Figter_data::IS_ARC[data_id]
    @s_shoot_se =       Figter_data::S_SHOOT_SE[data_id]
    @s_shoot_se_num =   Figter_data::S_SHOOT_SE_NUM[data_id]
    @s_base_atk =       Figter_data::S_BASE_ATK[data_id]
    @s_bro_atk =        Figter_data::S_BRO_ATK[data_id]
    @explosion_s =      Figter_data::EXPLOSION_SETTINGS[data_id]     
    
    @hero_atk_se  =      Figter_data::HERO_ATK_SE[data_id]    
    @hero_atk_se_num  =  Figter_data::HERO_ATK_SE_NUM[data_id]
    @hero_dead_se =      Figter_data::HERO_DEAD_SE[data_id]   
    @hero_dead_se_num =  Figter_data::HERO_DEAD_SE_NUM[data_id]   

    
    
    
    @hero_get_hit_se =     Figter_data::HERO_GET_HIT_SE[data_id]
    @hero_get_hit_se_num = Figter_data::HERO_GET_HIT_SE_NUM[data_id]
  end
  
  def update
    # 本地变量记录移动信息
    last_moving = moving?
    unless moving? or !wait? or 
          @move_route_forcing or $game_temp.message_window_showing
      case Input.dir8         
        when 2
          move_down 
        when 4
          move_left 
        when 6
          move_right 
        when 8
          move_up 
        when 1
          move_lower_left 
        when 3
          move_lower_right 
        when 7
          move_upper_left 
        when 9
          move_upper_right 
      end
    end
    # 本地变量记忆坐标
    last_real_x = @real_x
    last_real_y = @real_y
    
    update_stuff
    
    return if dead?
    
    #---<弹性滚动英雄>---
    elastically_scroll

    #-------------------
    # 不在攻击中的情况下
    unless attack? 
      # 按下 C 键的情况下
      if Input.trigger?(Input::C)
        attack if use_sp(@atk_cost) 
      end
    end
      
      
      
  
  
    
  end 
  
  #--------------------------------------------------------------------------
  # ● 弹性滚动英雄
  #-------------------------------------------------------------------------- 
  def elastically_scroll
    if $xse
    if @real_y > last_real_y and @real_y - $game_map.display_y > CENTER_Y
      # Scroll map down
      $game_map.scroll_down(@real_y - last_real_y)
    end
    # If character moves left and is positioned more let on-screen than
    # center
    if @real_x < last_real_x and @real_x - $game_map.display_x < CENTER_X
      # Scroll map left
      $game_map.scroll_left(last_real_x - @real_x)
    end
    # If character moves right and is positioned more right on-screen than
    # center
    if @real_x > last_real_x and @real_x - $game_map.display_x > CENTER_X
      # Scroll map right
      $game_map.scroll_right(@real_x - last_real_x)
    end
    # If character moves up and is positioned higher than the center
    # of the screen
    if @real_y < last_real_y and @real_y - $game_map.display_y < CENTER_Y
      # Scroll map up
      $game_map.scroll_up(last_real_y - @real_y)
    end
    end
    if @real_y - $game_map.display_y > 15*128 - 240*4
      $game_map.scroll_down(@real_y > $game_map.height*128 - 240*4 ? 
        (($game_map.height - 15)*128 - $game_map.display_y)/16.0 :
        ((@real_y - $game_map.display_y - 15*128 + 240*4)/16.0))
    end
    if @real_x - $game_map.display_x < 320*4 
      $game_map.scroll_left(@real_x < 320*4 ? $game_map.display_x/16.0 :
        (($game_map.display_x + 320*4 - @real_x)/16.0))
    end
    if @real_x - $game_map.display_x > 20*128 - 320*4 
      $game_map.scroll_right(@real_x > $game_map.width*128 - 320*4  ?
        (($game_map.width - 20)*128 - $game_map.display_x)/16.0 :
        (@real_x - $game_map.display_x - 20*128 + 320*4 )/16.0)
    end
    if @real_y - $game_map.display_y < 240*4
        $game_map.scroll_up(@real_y < 240*4 ?  $game_map.display_y/16.0 : 
      (($game_map.display_y+240*4-@real_y)/16.0))
    end
  end
  
  #--------------------------------------------------------------------------
  # ● 检查玩家格挡方向
  #--------------------------------------------------------------------------  
  def p_blocked?(target)
    if @shd
      #p target.direction != @direction
      return target.direction != @direction
    end
    return false
  end
  #--------------------------------------------------------------------------
  # ● 判断玩家的体力是否足够维持&&可以的话就扣掉相应的
  #--------------------------------------------------------------------------  
  def use_sp(sp) 
    show_temp_hpbar
    if @sp < sp
        $game_system.se_play($data_system.buzzer_se)
        return false
    else
        @sp -= sp if ! attack?
        return true
    end
  end
  
  #--------------------------------------------------------------------------
  # 0w0 格挡
  #--------------------------------------------------------------------------    
  def blocked  
    @animation_id = 120
    return if @def_se == nil
    Audio.se_play("Audio/SE/"+@def_se+(rand(@def_se_num)+1).to_s,100, 100)
  end  
  
  
  #------------------------------------------------------------------ --------
  # ● 攻击
  #--------------------------------------------------------------------------
  def attack
      
      if @is_arc and @ammo>0 #and not Kboard.keyb($R_Key_CTLR)
      archer_atk
      else
      infantry_atk
      end
  end  
    
    
  def infantry_atk
      animation_reset
      @action_mode = 1
      d = @direction
      case rand(2)+1
      when 1 
        @animation_id = (d == 2 ? 142  : d == 4 ? 143 : d == 6 ? 144 : 145)
      when 2
        @animation_id = (d == 2 ? 147  : d == 4 ? 148 : d == 6 ? 149 : 150)
      end  
      @character_name = @basic_character_name + "-atk-"+(rand(3)+1).to_s
      unless @hero_atk_se == nil
      Audio.se_play("Audio/SE/"+@hero_atk_se+ (rand(@hero_atk_se_num)+1).to_s,100, 100)
      end
      find_target
  end
  def archer_atk
    
    if shootable?
      animation_reset
      @action_mode = 1
      @character_name = @basic_character_name + "-shoot"
    else  
      $game_system.se_play($data_system.buzzer_se)
      Notification.post("你没有箭了...")
    end
    
    
  end  

  #--------------------------------------------------------------------------
  # ● 接触判定
  #--------------------------------------------------------------------------
  def check_event_trigger_touch(x, y)
    return
    result = []
    # 全事件的循环
    for fighter in $game_map.fighters.values
      # 事件坐标与目标一致的情况下
      if fighter.x == x and fighter.y == y
          result.push fighter if fighter.team != 1 and !fighter.dead? and !fighter.removed
      end
    end
    return result
  end  

  #--------------------------------------------------------------------------
  # ● 判断攻击？
  #--------------------------------------------------------------------------
  def attack?
      return (@action_mode == 1)
  end 
  #--------------------------------------------------------------------------
  # ● 防御
  #--------------------------------------------------------------------------
  def guard 
      #t = @target == nil ? @closet_enermy : @target
      #turn_toward_fighter(t)
      animation_reset
      @action_mode = 2
      @character_name = @basic_character_name + "-shd" 
  end   
  
  #--------------------------------------------------------------------------
  # ● 攻击结束。
  #--------------------------------------------------------------------------
  def attack_over
    #find_target
    archer_find_target if @is_arc
    
    cancel_action
    @character_name = @basic_character_name
    animation_reset
  end  
   #--------------------------------------------------------------------------
  # ● 取消动作
  #--------------------------------------------------------------------------
  def cancel_action
    @action_mode = 0
  end    
  #--------------------------------------------------------------------------
  # ● 寻找敌人
  #--------------------------------------------------------------------------
  def find_target
    list_of_fighter = []
    for fighter in $game_map.fighters.values
      # 事件坐标与目标一致的情况下
      x = fighter.x
      y = fighter.y
      case @direction
      when 2
      if fighter.team != 1 and !fighter.dead? and !fighter.removed
          list_of_fighter.push fighter if  ATK_DOWN_XY.include?([x-@x,y-@y])
      end
      when 4
      if fighter.team != 1 and !fighter.dead? and !fighter.removed
          list_of_fighter.push fighter if  ATK_LEFT_XY.include?([x-@x,y-@y])
      end
      when 6  
      if fighter.team != 1 and !fighter.dead? and !fighter.removed
          list_of_fighter.push fighter if  ATK_RIGHT_XY.include?([x-@x,y-@y])
      end
      when 8
      if fighter.team != 1 and !fighter.dead? and !fighter.removed
          list_of_fighter.push fighter if  ATK_UP_XY.include?([x-@x,y-@y])
      end
     end
    end
   
    return if list_of_fighter == nil or list_of_fighter == []
    list_of_fighter.each do|target|
      damage_process(target)
    end  
  end  

  def archer_find_target
    final_list = []
      right = []
      left = []
      up = []
      down = []
      
      for fighter in $game_map.fighters.values
        next if fighter.team == 1 or fighter.dead? or fighter.removed
        next if check_fighter_distance(fighter) > @engage_range
        
      # 事件坐标与目标一致的情况下
      x = fighter.x
      y = fighter.y
      
      
      
=begin      
      if (x == @x or x + WIDE == @x or x - WIDE == @x) 
        if y < @y
          up.push fighter
        elsif y > @y  
          down.push fighter
        end  
      elsif (y == @y or y + WIDE == @y or y - WIDE == @y)
        if x < @x
          left.push fighter
        elsif x > @x  
          right.push fighter
        end
      end  #if x == x
=end
    
    x_d = x - @x
    y_d = y - @y
    
    case @direction
    when 2 
      down.push fighter if y > @y and x_d.abs < y_d.abs
    when 4
      left.push fighter if x < @x and x_d.abs > y_d.abs
    when 6
      right.push fighter if x > @x and x_d > y_d.abs
    when 8  
      up.push fighter if y < @y and x_d.abs < y_d.abs
    end
      
        
      
      end # for
    
    case @direction
    when 2 
      final_list = down
    when 4
      final_list = left
    when 6
      final_list = right
    when 8  
      final_list = up
    end
    
    
    least = 99999
    least_fighter = nil
    final_list.each do|target|
      distance = (target.real_x - @real_x).abs+(target.real_y - @real_y).abs
      #p distance
      if distance <= least
        least = distance
        least_fighter = target
      end  
    end 
    #p "least",least
    target = least_fighter
    return if target == nil
    if shootable?
      result = rand(100)+1  <= get_acc(target)
      shot(target,result) 

    end
  
  
  end
  #--------------------------------------------------------------------------
  # ● 判断是否可以继续射
  #--------------------------------------------------------------------------
  def shootable?
    return @ammo > 0
  end  
  #--------------------------------------------------------------------------
  # ● 伤害计算
  #--------------------------------------------------------------------------
  def damage_process(target)
    target.show_temp_hpbar
    
    
    target.critical = false
    d = target.direction
    shd_armor_reduce = calculate_shd_armor_reduce(d)
    if rand(100) < @critical_hit 
      target.critical = true
      damage_reduce = 1
    else
      damage_reduce = calculate_damage_reduce(d)
    end  
    buodong = (rand(10)-5).round
    #远程与近程攻击力转换
    #######################
    #破甲伤害计算
    damage = (@bro_atk*damage_reduce).truncate
    target.hp -=  damage
    display_damage = damage
    if target.is_a?(EFS_Horseman)
      damage = @base_atk+@anti_cav
    else
      damage = @base_atk+@anti_inf
    end    
    
    if not @rushed and @move_type == 3
    damage+= @charge_boun 
    @rushed = true
    end

    
    shd_armor = 0
    if target.guard?
    shd_armor = target.shd_hp_max * shd_armor_reduce
    end
    armor = shd_armor + target.armor_hp_max

    damage = [buodong+5,(damage-armor)*damage_reduce+buodong].max
    
    #如果对方溃逃加成伤害
    damage = 2*damage - damage/2 if target.move_type == 4 
    #是否背击
    #target.lose_morale(5) if check_beiji(d)
    
    #浮动
    #damage = Rd.gauss(damage,2).round 
    
    target.hp -=  damage
    
    display_damage += damage

    target.add_to_popup_list(display_damage.round,target.critical,1)
    if target.critical == true
      target.add_to_popup_list("Critical!",false,15)
    end
      
    if target.dead?
      #死亡处理
      target.dead
      #提示信息
      display_killing_msg(target)
      #弹出金钱等
      gold = target.price/10
      gold = gold.round
      target.add_to_popup_list(gold.to_s + " " + $data_system.words.gold,false,15) if gold > 0
      exp =  target.exp
      target.add_to_popup_list("EXP " + exp.to_s,false,15) if exp > 0
      #获得经验
      gain_exp(target.exp)
      $game_party.gain_gold(gold)
    end  
=begin
        if @_collapse_duration == EXP
          if @battler.exp != 0
            result = 
            damage(result, false,false,false)
          end
        elsif @_collapse_duration == GOLD and @battler.gain_exp_act == true
          if @battler.gold != 0
            result = @battler.gold.to_s + " " + $data_system.words.gold

=end
    #闪烁动画
    shaker(2,5,15)
    #target.blow(0,1)
    target.animation_id= (rand(6)+124)
    
     #target不是重量级单位时
     if not target.heavy and target.critical == true
     target.jump_back(1)
     end
    #演奏SE  
    if target.guard? and target.direction != @direction and target.def_se != nil
    Audio.se_play("Audio/SE/"+target.def_se+ (rand(target.def_se_num)+1).to_s,se_v, 100)
    else  
    Audio.se_play("Audio/SE/"+@atk_se+ (rand(@atk_se_num)+1).to_s,se_v+20, 100)
    end
    
    Audio.se_play("Audio/SE/Footsound/man_hit ("+ (rand(20)+1).to_s+")",se_v(target), 100)
     
  end 
  
 #--------------------------------------------------------------------------
  # ● 伤害计算2 for arrow
  #--------------------------------------------------------------------------
  def damage_process_shoot(target)
    target.show_temp_hpbar
    target.try_dodge
        #执行特殊代码
    eval(@atk_code) if @atk_code != nil
    
    player_blocked = (target.is_a?(EFS_Hero) and target.p_blocked?(self))
    critical = false
       temp_animation_id = Wzj::HIT_ANIMATION_ID   
    return if target.dead?
    d = target.direction
    shd_armor_reduce = calculate_shd_armor_reduce(d)
    if rand(100) < @critical_hit 
      #damage_reduce = 1
      critical = true
      target.animation_id=Wzj::HIT_ANIMATION_ID_2 
    else
      #damage_reduce = calculate_damage_reduce(d)
    end  
    buodong = (rand(10)-5).round
    #远程与近程攻击力转换
    #######################
    #破甲伤害计算
    
    damage = @s_bro_atk
    target.hp -=  damage #*damage_reduce
    
    if target.is_a?(EFS_Horseman)
      damage = @s_base_atk+@anti_cav
    else
      damage = @s_base_atk+@anti_inf
    end    
    
    #damage+= @charge_boun unless @rushed 
    #@rushed = true
    
    shd_armor = 0
    if target.guard?
    shd_armor = target.shd_hp_max #* shd_armor_reduce
    end
    armor = shd_armor + target.armor_hp_max
    
    damage = [buodong+5,(damage-armor)+buodong].max
    
    #如果对方溃逃加成伤害
    damage = 2*damage - damage/2 if target.move_type == 4 

    target.hp -=  damage #*damage_reduce
    
    if target.dead?
      #死亡处理
      target.dead
      #提示信息
      display_killing_msg(target)
      #弹出金钱等
      gold = target.price/10
      gold = gold.round
      add_to_popup_list(gold.to_s + " " + $data_system.words.gold,false,15) if gold > 0
      exp =  target.exp
      add_to_popup_list("EXP " + exp.to_s,false,15) if exp > 0
      #获得经验
      gain_exp(target.exp)
      $game_party.gain_gold(gold)
    end  
    
    #闪烁动画
     target.animation_id=temp_animation_id
    #演奏SE  
    if target.guard? and target.shd_hp > 0 and target.direction != @direction and target.def_se != nil
    Audio.se_play("Audio/SE/"+target.def_se+ (rand(target.def_se_num)+1).to_s,se_v, 100)
    else  
    Audio.se_play("Audio/SE/"+@atk_se+ (rand(@atk_se_num)+1).to_s,se_v(target), 100)
    end
     
   end  
    
  
  #--------------------------------------------------------------------------
  # ● 放箭
  #--------------------------------------------------------------------------
  def shot(targt,hit)
    
    if @s_pass_by_se != nil
    Audio.se_play("Audio/SE/"+@s_pass_by_se+ (rand(@s_pass_by_se_num)+1).to_s,se_v+10, 100)
    end
    Audio.se_play("Audio/SE/"+@s_shoot_se+ (rand(@s_shoot_se_num)+1).to_s,100, 100)
    x_plus = targt.x - @x
    y_plus = targt.y - @y
    a = Game_Missile.new(self,x_plus,y_plus,hit,targt,@ammo_name,@ammo_d_name,@fly_type,@s_drop_se,@s_drop_se_num)
    $game_map.missiles.push a
    $scene.spriteset.add_missiles(a)
    @ammo -= 1
    show_temp_hpbar
    #target.add_to_popup_list("Miss",false) unless hit
    
    
    #a = Game_Missile_None_EFS(self,x_plus,y_plus,true,"Missile_CrossbowBolt","DROP_CrossbowBolt",0,"bolt_ground_0",8)
     #$scene.spriteset.add_missiles(a)

  end
  
  #--------------------------------------------------------------------------
  # ● 显示击杀与被击杀
  #--------------------------------------------------------------------------
  def display_killing_msg(target)
    return if target==nil
      if target.dead?
        if target.generate_killed
         Notification.font.color = Wzj::H_K_E_COLOR
         Notification.post(self.the_name+"击杀了"+target.the_name)
         Notification.font.color = Wzj::NORMAL_COLOR  
       else
         Notification.font.color = Wzj::H_B_E_COLOR
         Notification.post(self.the_name+"打昏了"+target.the_name)
         Notification.font.color = Wzj::NORMAL_COLOR        
       end
    # Notification.post(self.name+"获得"+enermy.exp.to_s+"经验") 
      end
      
  end
  #--------------------------------------------------------------------------
  # ● 更新攻击
  #--------------------------------------------------------------------------
  def update_atk
     @anime_count += 3
  end
  #--------------------------------------------------------------------------
  # ● 刷新画面
  #--------------------------------------------------------------------------
  def update_stuff
    
    #更新弹幕
    update_popup
    #更新状态
    update_states
    
    # 跳跃中、移动中、停止中的分支
    if jumping?
      update_jump
      update_atk  if attack?         #攻击时
         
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

    
    # 动画计数超过最大值的情况下
    # ※最大值等于基本值减去移动速度 * 1 的值
    if @anime_count > 18 - @move_speed * 2
      # 停止动画为 OFF 并且在停止中的情况下
      if not @step_anime and @stop_count > 0
        # 还原为原来的图形
        @pattern = @original_pattern
        @stop_count = 0
      # 停止动画为 ON 并且在移动中的情况下
      else
        
        if attack? or guard? or dead?
          @pattern = (@pattern + 1)% 4 unless @dead_anime_over # 更新图形
          if attack? and @pattern == 3
            attack_over
            action_cancel
          end
          if guard? and @pattern == 3
            action_cancel
          end
          if dead? and @pattern == 3
            @dead_anime_over = true
          end  
            
          
        else
        # 更新图形
          @pattern = (@pattern + 1) % 4
        end  
        
      end
      # 清除动画计数
      @anime_count = 0
    end
    # 等待中的情况下
    if @wait_count > 0
      # 减少等待计数
      @wait_count -= 1
      return
    end


    
  end
 #--------------------------------------------------------------------------
 # jump_forward
 #--------------------------------------------------------------------------
  def jump_forward(range)    
  jump_range = range
  dc = @direction
   unless jumping?        
       # p = jump_range
        range.times do 
          unless jumping? 
           if dc == 6              
              jump(jump_range,0) 
           elsif dc == 4 
              jump(-jump_range,0) 
           elsif dc == 2 
              jump(0,jump_range) 
           elsif dc == 8 
              jump(0,-jump_range) 
           end
              jump(0,0) if jump_range == 1
              jump_range -= 1  
              #p -= 1
           end               
         end
     end            
   end  
  def get_acc(target)
      case @direction
      when 2
        return @accuracy if target.direction == 8 or target.direction == 2
      when 4
        return @accuracy if target.direction == 6 or target.direction == 4
      when 6
        return @accuracy if target.direction == 4 or target.direction == 6
      when 8
        return @accuracy if target.direction == 2 or target.direction == 8
      end  
    return @accuracy/target.movement_speed if target.moving?
    return @accuracy 
  end
  #--------------------------------------------------------------------------
  # ● 死亡处理
  #--------------------------------------------------------------------------
  def dead 
      return if @already_deal_dead
      get_group.one_get_killed
      unless @hero_dead_se == nil
      Audio.se_play("Audio/SE/"+@hero_dead_se+ (rand(@hero_dead_se_num)+1).to_s,150, 100) 
      end
      action_cancel
      animation_reset
      @character_name = @basic_character_name + "-die"
      @deadbody = true
      @through = true
      @opacity = 185
      if @heavy
      Audio.se_play("Audio/SE/bodyfall_armour_0"+ (rand(6)+1).to_s,se_v, 100)
      else
      Audio.se_play("Audio/SE/bodyfall_0"+ (rand(1)+1).to_s,se_v, 100) 
      end  
      #Audio.se_play("Audio/SE/Footsound/man_death ("+ (rand(15)+1).to_s+")",se_v, 100)
      @already_deal_dead = true    
      
      Notification.post("英雄受伤了，士气大跌")
      $scene.team_groups.each do |g|
      g.add_state(6)
      end  
     $game_player.moveto(@x,@y)
     $game_player.kds
     $scene.player_controll = false
     
         #判断是否胜利！
    $scene.check_losing    

     
     
  end  
   
  #--------------------------------------------------------------------------
  # ● SE音量
  #--------------------------------------------------------------------------
  def se_v(targrt=nil)
    return 0 if targrt == nil 
    return 0 if $scene.efs_story_mode
    unless $scene.player_controll
    d = (targrt.x - $game_player.x).abs + (targrt.y - $game_player.y).abs
    else
    d = (targrt.x - @leader.x).abs + (targrt.y - @leader.y).abs
    end
    v = 100 - d*4
    return 0 if v <= 0
    return v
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
      
          return false if f.team != @team or f.attack? or f.guard?
          
          
        end
      end
    end
   # end #if @move_type == 1
    # 可以通行
    return true
  end
  
  
  
  
  
  
  
  
end
