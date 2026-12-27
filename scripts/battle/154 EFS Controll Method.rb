
class Scene_Map
  
  def _update_efs_input
      
      #return if @efs_story_mode
    
     if Kboard.keyboard($R_Key_ALT) #and $game_temp.inslg
      @c = @c ? false : true
      $game_switches[5] = @c
      $game_switches[6] = @c
    end 
    
    #-<调式功能键>------------
    if Input.trigger?(Input::B)

    #EFS_Army_Formation.new(@team_army,1,$game_player.x,$game_player.y,$game_player.direction)
    #EFS_Army_Formation.new(@enermy_army,1,$game_player.x,40,8) #test_data
     @enermy_army.member.each do|group|
       group.fighter.each do|f|
         next if f.dead? or f.removed
         f.hp=-1
         f.dead
         break
       end  
      end
    


    end
    #-<调式功能键>------------
    
  

    if Kboard.keyboard($R_Key_G) 
        counter = 0
     @team_army.member.each do|group|
       
      next if group == nil or group.get_all_dead
      counter+=1
       str = (group.morale/2 + group.army.morale/2).to_s + " = " + (group.morale/2).to_s + " " + (group.army.morale/2).to_s
       p group.name,(1-group.get_zhansun_inbattle)*100,str
       #group.fighter.each do|f|
       #  f.add_state(3)
      #   f.add_state(2)
      #   f.add_state(1)
       #end  
      end
         counter = 0
     @enermy_army.member.each do|group|
        counter += 1
      next if group == nil or group.get_all_dead
       str = (group.morale/2 + group.army.morale/2).to_s + " = " + (group.morale/2).to_s + " " + (group.army.morale/2).to_s
       #p str
       p group.name,(1-group.get_zhansun_inbattle)*100,str
     end
     
     
   end
   
    if Kboard.keyboard($R_Key_F) 
     @team_army.member.each do|group|
       
      next if group == nil or group.get_all_dead
        #p group.name, group.calculate_avg_engage_rangep
        group.fighter.each do|f|
          p f.move_speed
        end
      end

     
   end   
   

      if ! Kboard.keyb($R_Key_CTLR)
         if Kboard.keyboard($R_Key_1)
           
           #Notification.post("第1队！听我的命令！")
          @group_lisenter = [1] #group 1
          display_selected_groups
        elsif Kboard.keyboard($R_Key_2)
         
          @group_lisenter = [2] #group 2
           display_selected_groups
           #Notification.post("第2队！听我的命令！")
          elsif Kboard.keyboard($R_Key_3)
            
           @group_lisenter = [3] #group 3
           display_selected_groups
              #Notification.post("第3队！听我的命令！")
          elsif Kboard.keyboard($R_Key_4) 
            
           @group_lisenter = [4] #group 4
           display_selected_groups
               #Notification.post("第4队！听我的命令！")
          elsif Kboard.keyboard($R_Key_5)

           @group_lisenter = [5] #group 5
           display_selected_groups
              #Notification.post("第5队！听我的命令！")
          elsif Kboard.keyboard($R_Key_0)
      
            @group_lisenter = [1,2,3,4,5] #group All
            # display_selected_groups
            Notification.post("所有人！听我的命令！")
          end
      else # if ! Kboard.keyb($R_Key_CTLR)
         if Kboard.keyboard($R_Key_1)
          # Notification.post("第1队！听我的命令！")
          @group_lisenter.push 1 unless @group_lisenter.include?(1) #group 1
          display_selected_groups
          elsif Kboard.keyboard($R_Key_2) 
          @group_lisenter.push 2 unless @group_lisenter.include?(2)
          display_selected_groups
         #  Notification.post("第2队！听我的命令！")
          elsif Kboard.keyboard($R_Key_3) 
            @group_lisenter.push 3 unless @group_lisenter.include?(3)
            display_selected_groups
         #     Notification.post("第3队！听我的命令！")
          elsif Kboard.keyboard($R_Key_4) 
            @group_lisenter.push 4 unless @group_lisenter.include?(4)
            display_selected_groups
          #     Notification.post("第4队！听我的命令！")
          elsif Kboard.keyboard($R_Key_5)
            @group_lisenter.push 5 unless @group_lisenter.include?(5)
            display_selected_groups
           #   Notification.post("第5队！听我的命令！")
          elsif Kboard.keyboard($R_Key_0)
            @group_lisenter = [1,2,3,4,5] #group All
           Notification.post("所有人！听我的命令！")
           #display_selected_groups
          end
        
        
      end  
      #@group_lisenter
    if Kboard.keyboard($R_Key_Q) 
       Notification.post("听我下令！！")
        command_menu_movement
    elsif Kboard.keyboard($R_Key_W) 
        Notification.post("听我下令！！")
        command_menu_movement_2
    end
      
    if @player_controll
     _update_player_input
    else
      _update_comand_input
    end
      
    
  end
  def aviliable_groups
    i = 0
    for i in 0..4
      i += 1 if @team_groups[i].aviliable?
    end  
    #p i
    return i
  end
  def display_selected_groups
    #p "size",@group_lisenter.size
    if @group_lisenter.size >= aviliable_groups
        Notification.post("所有人！听我的命令！")
        return
    end  
      
      text = ""
         i = 0
       @team_groups.each do|group|
         i+=1
         next if group.get_all_dead 
         next if ! @group_lisenter.include?(i)
         text+= group.name
         text+= ","
       end
      
      text += "听我的命令！"
       Notification.post(text)
  end
  #--------------------------------------------------------
  # EFS系统 角色控制
  #--------------------------------------------------------  
  def _update_player_input  
    #缩写
=begin
  attr_accessor :cl.acc_value
  attr_accessor :cl.guard_value
  attr_accessor :cl.acc_cost
  attr_accessor :cl.jump_cost
  attr_accessor :cl.big_jump_cost
  attr_accessor :cl.sp_regained
  attr_accessor :cl.atk_cost
=end
    cl = @current_leader
    normal_speed = cl.get_speed
    accelerated_speed = normal_speed + cl.acc_value
    guard_speed = normal_speed - cl.guard_value
    
    return if cl == nil or cl.dead?
    
    #use_sp(50)
    
    accelarting = cl.move_speed == accelerated_speed ? true : false
    
    if Kboard.keyboard($R_Key_A) and not cl.jumping? and not cl.attack?
       cl.character_name = cl.basic_character_name + "-jump"
       if accelarting
         cl.animation_id = 117
         cl.jump_forward(2) if cl.use_sp(cl.big_jump_cost)
       else
        cl.animation_id = 117
        cl.jump_forward(1) if cl.use_sp(cl.jump_cost)
       end    
     end
     
    if Kboard.keyboard($R_Key_S)
        #use_item
        command_menu_use_item
    elsif Kboard.keyboard($R_Key_D)
        #use_spell    
    end
     

    
    #是否按键加速
    if Kboard.keyb($R_Key_LSHIFT) and  not cl.attack?
          
          cl.character_name = cl.basic_character_name + "-run" if not cl.jumping? 
          cl.move_speed = cl.use_sp(cl.acc_cost) ? accelerated_speed : normal_speed
        elsif Kboard.keyb($R_Key_Z) and not cl.dead? and  not cl.attack?
          
          name = @current_leader.basic_character_name + "-shd"  #rescue
          cl.character_name = name  if not cl.jumping? 
          cl.heavy = true
          cl.move_speed = guard_speed
          cl.shd = true 
          #cl.basic_character_name + "-shd" 
    else
       if not cl.attack? 
         cl.shd = false
         cl.heavy = false
         cl.character_name = cl.basic_character_name if not cl.jumping?
         cl.sp += cl.sp_regained
         cl.sp = [cl.sp,cl.sp_max].min
       end  
         cl.move_speed = normal_speed
    end             
    
 

  
  
  
  
  

    
  end
  #--------------------------------------------------------
  # EFS系统 主初始化函数：
  #--------------------------------------------------------  
  def _update_comand_input
  #-<方向键>------------   
      if Input.repeat?(Input::UP) 
          $game_player.moveto($game_player.x,$game_player.y-1)
        return
      end
      if Input.repeat?(Input::DOWN) 
          $game_player.moveto($game_player.x,$game_player.y+1)  
      return
      end
      if Input.repeat?(Input::RIGHT)  
          $game_player.moveto($game_player.x+1,$game_player.y)   
        return
      end
      if Input.repeat?(Input::LEFT) 
          $game_player.moveto($game_player.x-1,$game_player.y)   
       return
      end  
  end
  
  
  
end  
