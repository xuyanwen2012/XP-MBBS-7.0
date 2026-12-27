#==============================================================================
# ■ Scene_File
#------------------------------------------------------------------------------
# 　存档画面及读档画面的超级类。
#==============================================================================

class Scene_Map
   
  
  
  #--------------------------------------------------------------------------
  # ● 主处理
  #--------------------------------------------------------------------------
  def choose_map_main
    
    #====================DATA
        # 继续为有效的情况下、光标停止在继续上
    # 无效的情况下、继续的文字显示为灰色

    #========================GUI    
    @command_window.visible = false
    
    @old_command_window = Window_Title_Command.new(4)
    @old_command_window.disable_item(2) unless @continue_enabled
    @old_command_window.z=999
    @old_command_window.update_cursor_rect
    
    
    
    
    @window_map_list = Window_Maps_List.new
    @window_map_list.z= 999
    @window_map_list.y+=KGH::SLIDE*8
    @window_map_list.contents_opacity= 255-20*8
    @window_map_list.visible=true    
    @window_map_list.index=0
    @window_map_list.refresh
    #Window_Maps_List

    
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
      choose_map_update
      # 如果画面被切换的话就中断循环
     # if $scene != self
     if  @command_window.visible == true
        break
      end
      
    end
    #--------------------------------------------------------------------------
    # ● 文件选择 和左侧载图显示
    #--------------------------------------------------------------------------
    if @window_map_list != nil
      while @window_map_list.y+KGH::SLIDE < @window_map_list.origin_y + KGH::SLIDE*8
        Graphics.update
        #p @window_CB_selected_troop.y 
        @window_map_list.y+=KGH::SLIDE
        @window_map_list.contents_opacity-=20
        #@window_map_list.x+=KGH::SLIDE
        #@window_map_list.contents_opacity-=20
      end
      @window_map_list.dispose
    end
    
    @command_window.visible = true
    #@command_window.active = true
    @old_command_window.dispose
  end
  #--------------------------------------------------------------------------
  # ● 刷新画面
  #--------------------------------------------------------------------------
  def choose_map_update
    #--------------------------------------------------------------------------
    # ● 文件选择菜单 和 左侧的载图显示
    #--------------------------------------------------------------------------
    return if @window_map_list.disposed?
    if @window_map_list.y-KGH::SLIDE  > @window_map_list.origin_y

        @window_map_list.y-=KGH::SLIDE
        @window_map_list.contents_opacity+=20
      elsif @window_map_list.y != @window_map_list.origin_y
        @window_map_list.active = true
        @window_map_list.y=@window_map_list.origin_y
        @window_map_list.contents_opacity=255
      end
      
    update_cb_select_map
    
    if @window_map_list.active
      @window_map_list.update
      return
    end    
      


    
  
  end
  
  

  def update_cb_select_map
    
      
    #now_selected_map
    if Input.trigger?(Input::C)
        #进入选择士兵界面
        #操作
        $game_system.se_play($data_system.decision_se)
        back_to_title_normal
        @map_info = @window_map_list.now_selected_map
        # @command_window.visible = true
     end # Input.trigger?(Input::C)
    
    
      if Input.trigger?(Input::B)
        # 演奏取消 SE
        @force_back = true
        $game_system.se_play($data_system.cancel_se)
        back_to_title_normal
        #@command_window.visible = true
      end
  
  end

  


end
