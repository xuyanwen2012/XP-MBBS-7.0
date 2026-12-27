
class Scene_Map
  
  
  
  
  
  
  
  #-------------------------------------------------------
  # EFS系统  菜单  ·物品类
  #--------------------------------------------------------  
  def command_menu_use_item
    $game_system.se_play($data_system.decision_se)
    efs_item_bar = EFS_Battle_Item_Bar.new
    efs_item_bar.y =  422
    efs_item_bar.y+=KGH::SLIDE*8
    efs_item_bar.contents_opacity-=20*8
    efs_item_bar.visible=true
  
      loop do
        Graphics.update
        Input.update
        
          if efs_item_bar.y-KGH::SLIDE  > efs_item_bar.origin_y
            efs_item_bar.y-=KGH::SLIDE
            efs_item_bar.contents_opacity+=20
          elsif efs_item_bar.y != efs_item_bar.origin_y
            efs_item_bar.y=efs_item_bar.origin_y
            efs_item_bar.contents_opacity=255
          end
          
        
        efs_item_bar.update
        
        if Input.trigger?(Input::B)
          # 演奏取消 SE
          $game_system.se_play($data_system.cancel_se)
          #efs_item_bar.dispose
          break
        end
        if Input.trigger?(Input::C)
          # 演奏确定 SE
          $game_system.se_play($data_system.decision_se)
          
          @team_groups.each do |g|
            g.add_state(3)
          end  
          
        end
      end #loop do
    
    #--------------------------------------------------------------------------
    # ● 文件选择 和左侧载图显示
    #--------------------------------------------------------------------------
    if efs_item_bar != nil
      while efs_item_bar.y+KGH::SLIDE < efs_item_bar.origin_y + KGH::SLIDE*8
        Graphics.update
        efs_item_bar.y+=KGH::SLIDE
        efs_item_bar.contents_opacity-=20
      end
      efs_item_bar.dispose
    end
    
    
  end
  
  
  #--------------------------------------------------------
  # EFS系统 指挥 菜单  ·移动类
  #--------------------------------------------------------  
  def command_menu_movement

      
      # 演奏确定 SE
      $game_system.se_play($data_system.decision_se)
      cmd = Window_Command.new(160,["跟随","前进","坚守"])
      cmd.x = 320-cmd.width/2
      cmd.y = 240-cmd.height/2
      cmd.opacity = Wzj::OPACITY_IN_SLG 
      loop do
        Graphics.update
        Input.update
        cmd.update #if not cmd.disposed?
        if Input.trigger?(Input::B)
          # 演奏取消 SE
          $game_system.se_play($data_system.cancel_se)
          cmd.dispose
          break
        end
        if Input.trigger?(Input::C)
          # 演奏确定 SE
          $game_system.se_play($data_system.decision_se)
          case cmd.index
          when 0
            cmd.dispose
            Notification.post("跟我来！")
            command_follow
            break
          when 1
            cmd.dispose
            Notification.post("前进！")
            command_advance
            break
          when 2
            cmd.dispose
            Notification.post("坚守这里！")
            command_regroup
            break            
          end #case
          
#          cmd.dispose
          
        end #if
      end #loop

  
  
  end #def
#--------------------------------------------------------
  # EFS系统 指挥 菜单  ·移动类
  #--------------------------------------------------------  
  def command_menu_movement_2

      
      # 演奏确定 SE
      $game_system.se_play($data_system.decision_se)
      cmd = Window_Command.new(160,["冲锋","撤退"])
      cmd.x = 320-cmd.width/2
      cmd.y = 240-cmd.height/2
      cmd.opacity = Wzj::OPACITY_IN_SLG 
      loop do
        Graphics.update
        Input.update
        cmd.update #if not cmd.disposed?
        if Input.trigger?(Input::B)
          # 演奏取消 SE
          $game_system.se_play($data_system.cancel_se)
          cmd.dispose
          break
        end
        if Input.trigger?(Input::C)
          # 演奏确定 SE
          $game_system.se_play($data_system.decision_se)
          case cmd.index
          when 0
            cmd.dispose
             Notification.post("冲锋！")
            command_charge
            break    
          when 1
            cmd.dispose
            Notification.post("撤退！")
            command_retreat
            break        
            
          end #case
          
#          cmd.dispose
          
        end #if
      end #loop

  
  
  end #def
    
    
    
    
  
  def command_charge
    
   # @group_lisenter
    i = 0
   @team_groups.each do|group|
     i+=1
     next if group.get_all_dead or group.group_move_type == 4
     next if ! @group_lisenter.include?(i)
     group.charge(true)
   end
   

  end
  def command_advance
    i = 0
    if @current_leader == nil

   @team_groups.each do|group|
     i+=1
     next if group.get_all_dead or group.group_move_type == 4
     next if ! @group_lisenter.include?(i)
     group.advance_forward(3)
   end

=begin


=end


    else #@current_leader ##########

       @team_groups.each do|group|
         i+=1
         next if group.get_all_dead or group.group_move_type == 4
         next if ! @group_lisenter.include?(i)
             cp = group.captain
              t_e = cp.find_closest_enermy
         d =     get_d_toward(cp.x,cp.y,t_e.x,t_e.y)
         group.advance_forward(3,d)
       end
    end #@current_leader ############
  end
  
  def command_follow

        i = 0
       @team_groups.each do|group|
         i+=1
         next if group.get_all_dead or group.group_move_type == 4
		 next if ! @group_lisenter.include?(i)
			#group.fighter.each do|f|
			#	f.action_cancel
			#end 	
         group.set_move_type(2)
         
         
       end

  end

  



  def command_regroup 
    
    the_goal_x,the_goal_y = let_user_choose_a_goal
     
    return if the_goal_x == nil
    
=begin
     if @current_leader == nil
      

        i = 0
       @team_groups.each do|group|
         i+=1
         next if group.get_all_dead or group.group_move_type == 4
         next if ! @group_lisenter.include?(i)
         group.advance_forward(0)
       end





    else #    if @current_leader == nil
=end

    if @group_lisenter == [1,2,3,4,5] #suo you rne
    team_formation =  EFS_Army_Formation.new(@team_army,1)
      if @current_leader == nil
        team_formation.start(the_goal_x,the_goal_y,@target_d,true)
      else  
        team_formation.start(the_goal_x,the_goal_y,@current_leader.direction,true)
      end
    for groups in @team_groups
    next unless groups.aviliable?
    groups.set_move_type(1)
    end
    else #duiwu
        temp = []
        i = 0
       @team_groups.each do|group|
         i+=1
         next if group.get_all_dead 
         next if ! @group_lisenter.include?(i)
         temp.push group
       end
       size = temp.size
       #p size
       for j in temp.size - 1 ...5
        temp.push EFS_Groups.new([])
        #p j
       end  
         
    team_formation =  EFS_Army_Formation.new(temp,1)
    if size == 1
    cp = temp[0].captain
    t_e = cp.find_closest_enermy
    return if t_e.nil?
    team_formation.start(the_goal_x,the_goal_y,get_d_toward(cp.x,cp.y,t_e.x,t_e.y),true)
      else
      if @current_leader == nil
        team_formation.start(the_goal_x,the_goal_y,@target_d,true)
      else  
        team_formation.start(the_goal_x,the_goal_y,@current_leader.direction,true)
      end
      end  
    #for groups in @team_groups
    for groups in temp
    next unless groups.aviliable?
    groups.set_move_type(1)
    end
        
    
    end # if  @group_lisenter
      
      
    
    #end #    if @current_leader == nil
    
    
    
  end

  
  #--------------------------------------------------------
  # 向玩家索取坐标
  #--------------------------------------------------------  
  def let_user_choose_a_goal
    # 演奏确定 SE
    $game_system.se_play($data_system.decision_se)
    final_x = nil
    final_y = nil
    unless @player_controll
      x= $game_player.x
      y= $game_player.y
    else
      x= @current_leader.x
      y= @current_leader.y
    end  
      
     $game_player.moveto(x,y)
     $game_player.transparent = false
     
     $game_player.kds

      loop do
       pl = $game_player
       @efs_last_real_x = pl.real_x
       @efs_last_real_y = pl.real_y
       @spriteset.update
       $game_system.update
       Graphics.update
       Input.update
       $game_screen.update
       _update_comand_input

        
        if Input.trigger?(Input::B)
          # 演奏取消 SE
          $game_system.se_play($data_system.cancel_se)
          $game_player.transparent = true if @player_controll
          return nil,nil
          break
        end
        if Input.trigger?(Input::C)
          # 演奏确定 SE
          $game_system.se_play($data_system.decision_se)
           final_x = $game_player.x
           final_y = $game_player.y
            break
        end #if
      end #loop
        
      $game_player.transparent = true if @player_controll
      
      return final_x, final_y
      
  end #def
  
  
  def command_retreat
    return unless confirm(true)
    
    
    
   # @group_lisenter
    i = 0
     @team_groups.each do|group|
     i+=1
     next if group.get_all_dead or group.group_move_type == 4
     next if ! @group_lisenter.include?(i)
     
     zhansun = group.get_zhansun_inbattle
     if zhansun <= 0.8
       group.retreat
     else
       Notification.post(group.name+"现在无法撤退！")
     end
       
     
   end
   

  end

  

  
  
end  
