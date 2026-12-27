
class Scene_Map

  #--------------------------------------------------------
  # ●爆炸 (中心X，中心Y，中心伤害，范围，动画ID，施放者，队伍不受（0是所有人受）是否留垃圾)
  #--------------------------------------------------------  
  def EFS_Explosion(x,y,ini_damage,range,animation_id,shifazhe = nil,team = 0,trash = true)
    if trash
      keng = conjure_temp(x,y,"trash","180-Switch03",8,1,false)
      yan = conjure_temp(x,y,"trash","197-Support05",4,0,true)
    end
    event = conjure_temp(x,y,"EXPLOSION","",2)
    refresh_screen
    event.animation_id = animation_id
    $game_screen.start_shake(power(x,y,15,1),power(x,y,20,1),45)
    $game_screen.start_flash(Color.new(255,255,255,power(x,y,100,4)), 10)
    
    for f in $game_map.fighters.values
      next if team != 0 and f.team == team 
      next if f.dead?
      f_juli = juli(f.x,f.y,x,y)
      if f_juli <= range
        damage =  (range-f_juli)*ini_damage/(range+0.0)
        nature_damage(f,damage,shifazhe,Wzj::ONFIRE_ANIMATION)
        f.zhafei(x,y,5) if damage >=25
        
      end
        
    
    end
    

    keng .animation_id = 141 #123
    
    
  end
  
  
  def nature_damage(target,damage,shifazhe,animation)
    target.hp -=  damage 
    
    if target.dead? #如果对手死了
      target.dead
      #提示信息
      display_nature_killing_msg(target,shifazhe)
    end  
    #如果目标是玩家控制的英雄
    if target.is_a?(EFS_Hero)
      $game_screen.start_shake(5,10,20)
      unless target.hero_get_hit_se==nil
      Audio.se_play("Audio/SE/"+target.hero_get_hit_se+ (rand(target.hero_get_hit_se_num)+1).to_s,100, 100)
      end      
    end
      
    #闪烁动画
     target.animation_id=  animation if damage >=25

  
  end
  
  def display_nature_killing_msg(target,shifazhe)
    return if target==nil
    if(shifazhe == nil)
      if(target.team == 2)#敌军
        if target.dead?
          if target.killed? 
            Notification.font.color =  Wzj::T_K_E_COLOR
            Notification.post(target.the_name+"被杀了") 
            Notification.font.color = Wzj::NORMAL_COLOR
          else
            Notification.font.color =  Wzj::T_B_E_COLOR
            Notification.post(target.the_name+"被击昏了")
            Notification.font.color = Wzj::NORMAL_COLOR
          end
        end
      else#我军
        if target.dead?
          if target.killed? 
            Notification.font.color =  Wzj::E_K_T_COLOR
            Notification.post(target.the_name+"被杀了") 
            Notification.font.color = Wzj::NORMAL_COLOR
          else
            Notification.font.color =  Wzj::E_B_T_COLOR
            Notification.post(target.the_name+"被击昏了")
            Notification.font.color = Wzj::NORMAL_COLOR
          end
        end
      end  #if(target.team == 2)#敌军
    else #if 释放者 ！= nil
            if(target.team == 2)#敌军
        if target.dead?
          if target.killed? 
            Notification.font.color =  Wzj::T_K_E_COLOR
            Notification.post(target.the_name+"被杀了") 
            Notification.font.color = Wzj::NORMAL_COLOR
          else
            Notification.font.color =  Wzj::T_B_E_COLOR
            Notification.post(target.the_name+"被击昏了")
            Notification.font.color = Wzj::NORMAL_COLOR
          end
        end
      else#我军
        if target.dead?
          if target.killed? 
            Notification.font.color =  Wzj::E_K_T_COLOR
            Notification.post(target.the_name+"被杀了") 
            Notification.font.color = Wzj::NORMAL_COLOR
          else
            Notification.font.color =  Wzj::E_B_T_COLOR
            Notification.post(target.the_name+"被击昏了")
            Notification.font.color = Wzj::NORMAL_COLOR
          end
        end
      end  #if(target.team == 2)#敌军
        if target.team == 2 #di军
          if target.dead?
            if target.killed? 
              Notification.font.color =  Wzj::T_K_E_COLOR
              Notification.post(shifazhe.the_name+"击杀了"+target.the_name) 
              Notification.font.color = Wzj::NORMAL_COLOR
            else
              Notification.font.color =  Wzj::T_B_E_COLOR
              Notification.post(shifazhe.the_name+"打昏了"+target.the_name)
              Notification.font.color = Wzj::NORMAL_COLOR
            end
          end
        else #wo军
          if target.dead?
            if target.killed? 
              Notification.font.color =  Wzj::E_K_T_COLOR
              Notification.post(shifazhe.the_name+"击杀了"+target.the_name) 
              Notification.font.color = Wzj::NORMAL_COLOR
            else
              Notification.font.color =  Wzj::E_B_T_COLOR
              Notification.post(shifazhe.the_name+"打昏了"+target.the_name)
              Notification.font.color = Wzj::NORMAL_COLOR
            end #shasile
           
          end #死了
      
        end  #哪个军
      
      
    end #释放者
    
    
    
  
  end # def
  
  def power(x,y,initial,rate)
    unless @player_controll
    d = (x - $game_player.x).abs + (y - $game_player.y).abs
    else
    d = (x - @current_leader.x).abs + (y - @current_leader.leader.y).abs
    end
    v = initial - d*rate
    return 0 if v <= 0
    return v
  end
  
  # 生成临时物
  def conjure_temp(x,y,name,character_name,d,pattern = 0,moving = false)
    e = Game_Event.new($game_map.map_id,produce_event_temp(x,y,name,character_name,d,pattern,moving)) 
    # 生成实例
    $game_map.events[$game_map.events.size+1] = e
    # 处理各项属性
    $game_map.map.events[$game_map.events.size] = produce_event_temp(x,y,name,character_name,d,pattern,moving)
    return e
  end
    
  
  def refresh_screen
    # 重置
    @spriteset.dispose
    @spriteset = Spriteset_Map.new
#    @spriteset.efs_refresh_character
    
    
  end  
  
  
  # 开始生产召唤物
  def produce_event_temp(x,y,name,character_name,d,pattern = 0,moving = false)
    e = RPG::Event.new(x,y)
    e.id = $game_map.events.size
    e.name = name
    e.pages = [RPG::Event::Page.new]   
    e.pages[0].graphic = RPG::Event::Page::Graphic.new
    e.pages[0].graphic.character_name = character_name
    e.pages[0].graphic.pattern = pattern
    e.pages[0].graphic.direction = d
    e.pages[0].through = true 
    e.pages[0].move_frequency = 6
    e.pages[0].move_speed = 3
    e.pages[0].step_anime = moving
    return e
  end 
  
  
  
  
end  
=begin
    
  # 召唤的函数
  def conjure_slg(x,y,name,character_name,d)
    # 生成实例
    $game_map.events[$game_map.events.size+1] = Game_Event.new($game_map.map_id,produce_event_slg(x,y,name,character_name,d)) 
    # 处理各项属性
    $game_map.map.events[$game_map.events.size] = produce_event_slg(x,y,name,character_name,d)
    # 重置
    @spriteset.dispose
    @spriteset = Spriteset_Map.new
    
  end
    
  # 开始生产召唤物
  def produce_event_slg(x,y,name,character_name,d)
    e = RPG::Event.new(x,y)
    e.id = $game_map.events.size
    e.name = name
    e.pages = [RPG::Event::Page.new]   
    e.pages[0].graphic = RPG::Event::Page::Graphic.new
    e.pages[0].graphic.character_name = character_name
    e.pages[0].graphic.direction = d
    e.pages[0].through = false 
    return e
  end 


=end
