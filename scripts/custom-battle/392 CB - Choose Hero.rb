#==============================================================================
# ■ Scene_File
#------------------------------------------------------------------------------
# 　存档画面及读档画面的超级类。
#==============================================================================

class Scene_Map
   
  
  
  #--------------------------------------------------------------------------
  # ● 主处理
  #--------------------------------------------------------------------------
  def choose_hero_main
    
    #====================DATA

    #========================GUI    
    @command_window.visible = false
    

    @window_hero_list = Window_Heros.new
    @window_hero_list.z= 999
    @window_hero_list.y+=KGH::SLIDE*8
    @window_hero_list.contents_opacity= 255-20*8
    @window_hero_list.visible=true    
    
    #@help_window_hero = Window_Hero_Info.new
    #Window_Maps_List

    @hero_base = Sprite.new
    @hero_base.bitmap = RPG::Cache.title("choose-hero-base")
    @hero_base.z= 998
    @hero_base.opacity = 255-20*8
    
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
      choose_hero_update
      # 如果画面被切换的话就中断循环
     # if $scene != self
     if  @command_window.visible == true
        break
      end
      
    end
    #--------------------------------------------------------------------------
    # ● 文件选择 和左侧载图显示
    #--------------------------------------------------------------------------
    if @window_hero_list != nil
      while @window_hero_list.y+KGH::SLIDE < @window_hero_list.origin_y + KGH::SLIDE*8
        Graphics.update
        #p @window_CB_selected_troop.y 
        @window_hero_list.y+=KGH::SLIDE
        @window_hero_list.contents_opacity-=20
        @hero_base.opacity-=20
      end
      @window_hero_list.dispose
    end
    @hero_base.dispose
    @command_window.visible = true
    #@help_window_hero.dispose
  end
  #--------------------------------------------------------------------------
  # ● 刷新画面
  #--------------------------------------------------------------------------
  def choose_hero_update
    
    
    #--------------------------------------------------------------------------
    # ● 文件选择菜单 和 左侧的载图显示
    #--------------------------------------------------------------------------
      if @window_hero_list.y-KGH::SLIDE  > @window_hero_list.origin_y
        
        @window_hero_list.y-=KGH::SLIDE
        @window_hero_list.contents_opacity+=20
        @hero_base.opacity += 20
        #p 1
      #  p  @window_hero_list.contents_opacity
      elsif @window_hero_list.y != @window_hero_list.origin_y
        @window_hero_list.active = true
        @window_hero_list.y=@window_hero_list.origin_y
        @window_hero_list.contents_opacity=255
        @hero_base.opacity = 255
      end
      
    update_cb_select_hero
    
    if @window_hero_list.active
      @window_hero_list.update
      return
    end    
      


    
  
  end
  
  

  def update_cb_select_hero
    
      
    #now_selected_map
    if Input.trigger?(Input::C)
        #进入选择士兵界面
        #操作
        $game_system.se_play($data_system.decision_se)
        back_to_title_normal
        @selected_hero = @window_hero_list.now_selected_hero
        
     end # Input.trigger?(Input::C)
    
    
      if Input.trigger?(Input::B)
        # 演奏取消 SE
        @force_back = true
        $game_system.se_play($data_system.cancel_se)
        back_to_title_normal
      end
  
  end

  


end
