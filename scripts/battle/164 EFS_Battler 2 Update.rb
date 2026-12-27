#==============================================================================
# ■ Game_Character (分割定义 2)
#------------------------------------------------------------------------------
# 　处理角色的类。本类作为 Game_Player 类与 Game_Event
# 类的超级类使用。
#==============================================================================

class EFS_Battler < Game_Character
  
 #--------------------------------------------------------------------------
  # ● 刷新画面
  #--------------------------------------------------------------------------
  def update
    #
    return if @removed
    #更新弹幕
    update_popup
    #更新士气
    update_morale
    #更新状态
    update_states
    # 连续伤害
    check_slip_damage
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
    # 动画计数超过最大值的情况下
    # ※最大值等于基本值减去移动速度 * 1 的值
    if @anime_count > 18 - @move_speed * 2
      # 停止动画为 OFF 并且在停止中的情况下
      if not @step_anime and @stop_count > 0
        # 还原为原来的图形
        @pattern = @original_pattern
      # 停止动画为 ON 并且在移动中的情况下
      else
        if attack? or guard? or dead?
          #p @pattern,(@pattern + 1)% 4,@dead_anime_over
          
          unless @dead_anime_over
          @pattern = (@pattern + 1)% 4  # 更新图形
          else
          @pattern = 3
          end  
          if attack? and @pattern == 3
            attack_over
            action_cancel
          end
          if guard? and @pattern == 3
            #@forced_block = false
            action_cancel
          end
          if dead? and @pattern == 3
            @dead_anime_over = true
         # @character_name = @basic_character_name + "-die"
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
    
    ###如果逃离了交战范围
    unless @target.is_a?(EFS_Hero)
      if not check_ready_to_fight(@target) and not dead?
        unless @forced_block
        @target = nil
        action_cancel
        end
      end  
    else
      #如果英雄逃离了3格远
      (@target.add_to_popup_list("Dodge",false) ;@target = nil;action_cancel)  if check_hero_distance >= 32*3
    end
    
    # 如果停止计数超过了一定的值(由移动频度算出)
    if @stop_count > (40 - @move_frequency * 2) * (6 - @move_frequency)
      
    #寻找最近敌人
    @closet_enermy = find_closest_enermy    
    
      # 移动类型分支
      case @move_type
      when 1  # 坚守这里
            move_type_toward_xy(@goal_x,@goal_y)
            d = @direction
            fix_x = d == 4 ? -1 : d == 6 ? 1 : 0
            fix_y = d == 2 ? 1 : d == 8 ? -1 : 0  
            check_event_trigger_touch(@x+fix_x,@y+fix_y)
      when 2  # 跟随主角
        move_type_toward_leader
      when 3  # 向最近敌人移动
        move_type_toward_event(@closet_enermy,6)
      when 4 
        move_type_retreat(@spawn_x,@spawn_y)
      when 5  
        move_type_victory
      end
    end
    
  end
  
  
  def check_hero_distance
    x = @target.screen_x - screen_x
    y = @target.screen_y - screen_y
    return Math.sqrt(x * x + y * y)
    
  end  
  
   

  #--------------------------------------------------------------------------
  # ● 处理所有的每步更新内容
  #--------------------------------------------------------------------------
   def check_every_step_update(x,y)
     return #unless self.moving?
     #地形
     t = terrain_tag
     case t
     when 0
      
     when 1
      
     when 2
      
     end
     
   end
   
   

  #--------------------------------------------------------------------------
  # ● 更新逃跑
  #--------------------------------------------------------------------------
  def update_runing_away
    #@step_anime = true
    turn_away_from_fighter(@closet_enermy)
    @opacity -= 5
    if @opacity <= 0
      remove_from_battle if not @removed
    end  
  end
  
  def remove_from_battle
    @through = true
    @removed = true
    @deleteable = true     
    if self.team == 1
    $scene.check_losing
    Notification.post("我军"+@the_name+"逃跑了")
    else
    $scene.check_winning
    Notification.post("敌军"+@the_name+"逃跑了")
    end

  end  
  
  
  
  #--------------------------------------------------------------------------
  # ● 判断是否死亡
  #--------------------------------------------------------------------------
  def dead?
    return @hp<= 0
  end  
  
  def drop_blood
    b = Game_Blood.new(self)
    $game_map.bloods.push b
    $scene.spriteset.add_blood(b)
  end 
  
  

  #--------------------------------------------------------------------------
  # ● 更新士气
  #--------------------------------------------------------------------------  
  def update_morale
    #regain_morale
    #return
    if not @run_away and @temp_run_away_count == 0 and not @no_more_temp_run
      limit = @hp_max*(100-@morale)/100.0
      if morale <= 0 or @hp <= limit #/2 
      #士气崩溃 
      @animation_id = 152  
      start_temp_runaway 
      @no_more_temp_run = true 
      end
    end  
      
    

    
    
  end  
  #limit = @hp_max*@morale_limit/100.0
    #(@move_type = 4 ; @animation_id = 152 ;  @run_away = true)if @hp <= limit and not @run_away

    

  
  
  
end
