#==============================================================================
# ■ Scene_File
#------------------------------------------------------------------------------
# 　存档画面及读档画面的超级类。
#==============================================================================

class Scene_Map
   
  
  
  
  def back_to_title_normal
    @command_window.visible = true
  end  
  
  
  # 存档标记
  #--------------------------------------------------------------------------
  # ● 初始化对像
  #--------------------------------------------------------------------------
  def custom_battle_initialize

  end
  #--------------------------------------------------------------------------
  # ● 主处理
  # type: 0 : player, 1. enermy
  #--------------------------------------------------------------------------
  def custom_battle_main(player_or_enermy = 0,aviliable_groups = 5,aviliable_num_per_group = 10)
    
    #====================DATA
    
    @selected_units = []
    @max_group = aviliable_groups
    @max_per_group = aviliable_num_per_group
    for i in 0..@max_group-1
    @selected_units[i] = []
    end
    #========================GUI
    @command_window.visible = false
    
    @window_choice = Window_Choice.new("返回菜单？")
    @window_choice.z = 1000
    @window_choice.visible = false
    @window_choice.active = false
    
    @window_CB_selected_troop = Window_CustomBattle.new(0,aviliable_groups,aviliable_num_per_group,player_or_enermy)
    @window_CB_selected_troop.z= 999
    @window_CB_selected_troop.y =  @window_CB_selected_troop.origin_x
    @window_CB_selected_troop.y+=KGH::SLIDE*8
    #p @window_CB_selected_troop.y
    @window_CB_selected_troop.contents_opacity-=20*8
    @window_CB_selected_troop.visible=true
    #p @window_CB_selected_troop.contents_opacity
    
  
    #@help_window = Window_Troop_Info.new
    
    @window_troops_list = Window_Troops_List.new
    @window_troops_list.z= 999
    @window_troops_list.y+=KGH::SLIDE*8
    @window_troops_list.contents_opacity= 255-20*8
    @window_troops_list.visible=true
    
    
#    @window_troops_list.help_window= Window_Troop_Info.new
    
    
    # 执行过渡
    Graphics.transition
    # 主循环
    loop do
      
      #画面、地图刷新
      $game_system.update
      $game_screen.update
      $game_map.update
      #各种刷新
      @spriteset.update #if @spriteset!=nil
      
      
      # 刷新游戏画面
      Graphics.update
      # 刷新输入信息
      Input.update
      # 刷新画面
      custom_battle_update
      # 如果画面被切换的话就中断循环
     # if $scene != self
     if @command_window.visible == true
        break
      end
    end
    #--------------------------------------------------------------------------
    # ● 文件选择 和左侧载图显示
    #--------------------------------------------------------------------------
    if @window_CB_selected_troop != nil
      while @window_CB_selected_troop.y+KGH::SLIDE < @window_CB_selected_troop.origin_y + KGH::SLIDE*8
        Graphics.update
        #p @window_CB_selected_troop.y 
        @window_CB_selected_troop.y+=KGH::SLIDE
        @window_CB_selected_troop.contents_opacity-=20
        @window_CB_selected_troop.x+=KGH::SLIDE
        @window_CB_selected_troop.contents_opacity-=20
        @window_troops_list.y+=KGH::SLIDE
        @window_troops_list.contents_opacity-=20
        @window_troops_list.x-=KGH::SLIDE
        @window_troops_list.contents_opacity-=20
        
      end
      @window_CB_selected_troop.dispose
      @window_troops_list.dispose
      @window_choice.dispose
    end
    # 准备过渡
    #Graphics.freeze
    # 释放窗口
   #@help_window.dispose
   # @help_back.dispose
    #@back.dispose
    #--------------------------------------------------------------------------
    # ● 是否选择窗口
    #--------------------------------------------------------------------------
    #@window_choice.dispose
    
    @command_window.visible = true
    
  end
  #--------------------------------------------------------------------------
  # ● 刷新画面
  #--------------------------------------------------------------------------
  def custom_battle_update
    #--------------------------------------------------------------------------
    # ● 文件选择菜单 和 左侧的载图显示
    #--------------------------------------------------------------------------
      if @window_CB_selected_troop.y-KGH::SLIDE  > @window_CB_selected_troop.origin_y

        @window_CB_selected_troop.y-=KGH::SLIDE
        @window_CB_selected_troop.contents_opacity+=20
      elsif @window_CB_selected_troop.y != @window_CB_selected_troop.origin_y
        
        @window_CB_selected_troop.y=@window_CB_selected_troop.origin_y
        @window_CB_selected_troop.contents_opacity=255
      end
      if @window_troops_list.y-KGH::SLIDE  > @window_troops_list.origin_y

        @window_troops_list.y-=KGH::SLIDE
        @window_troops_list.contents_opacity+=20
      elsif @window_troops_list.y != @window_troops_list.origin_y
        
        @window_troops_list.y=@window_troops_list.origin_y
        @window_troops_list.contents_opacity=255
      end
      
    update_costum_battle  
    #文件选择
    if @window_troops_list.active
      @window_troops_list.update
      return
    end    
    if @window_CB_selected_troop.active
      @window_CB_selected_troop.update
      return
    end

  
  end
  
  

  def update_costum_battle
    
      
    
    if Input.trigger?(Input::C)
        #进入选择士兵界面
       if @window_CB_selected_troop.v_index == 0   #进入选择士兵界面
        
        
        $game_system.se_play($data_system.decision_se)
        if @window_CB_selected_troop.active
           @window_CB_selected_troop.active = false
            @window_troops_list.active = true
        else  
      #选择士兵  
          if  @window_CB_selected_troop.item_num < @window_CB_selected_troop.item_max
            @selected_units[@window_CB_selected_troop.index].push @window_troops_list.now_selected_troop
            @window_CB_selected_troop.set_units(@selected_units)
            @window_CB_selected_troop.refresh
          else
             $game_system.se_play($data_system.buzzer_se)
          end #<
      
        end #@window_CB_selected_troop.active
      else #@window_CB_selected_troop.v_index == 0
        #操作
        $game_system.se_play($data_system.decision_se)
        if @window_CB_selected_troop.second_index == 0 
            nothing = true
            for i in 0...@selected_units.size
              nothing = false if @selected_units[i].size != 0
            end  
            if nothing
               $game_system.se_play($data_system.buzzer_se)
            else
            back_to_title_normal
            end
        elsif @window_CB_selected_troop.second_index == 1
           @window_CB_selected_troop.delete_last_troop#
        elsif @window_CB_selected_troop.second_index == 2  
           @window_CB_selected_troop.empty_troops
        end 
      end  #@window_CB_selected_troop.v_index == 0
        
     end # Input.trigger?(Input::C)
    
    
    
    
      if Input.trigger?(Input::B)
        # 演奏取消 SE
        $game_system.se_play($data_system.cancel_se)
        if @window_CB_selected_troop.active
          
          @force_back = true
          back_to_title_normal

            
        else  
          @window_CB_selected_troop.active = true
          @window_troops_list.active = false
        end
        
       
      end
  
  end

  


end
