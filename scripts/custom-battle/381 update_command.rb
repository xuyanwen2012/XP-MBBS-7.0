class Scene_Map
  #--------------------------------------------------------------------------
  # ● 刷新主菜单
  #--------------------------------------------------------------------------
  def update_command
    if Input.trigger?(Input::C)
      Notification.clear 
      # 命令窗口的光标位置的分支
      case @command_window.index
      when 0  # new game
        command_new_game
      when 1  # tutorial
        command_tutorial
      when 2  # continue
        command_continue
      when 3  # historyical
        command_historical_battle
      when 4  # custom battle
        command_custom_battle
        
      when 5  # setting
        command_setting
      when 6  # shutdown
        command_shutdown  
      end
      
      
      
      
    end
  end
  #--------------------------------------------------------------------------
  # ● 命令 : 新游戏
  #--------------------------------------------------------------------------
  def command_new_game
    # 演奏确定 SE
    $game_system.se_play($data_system.decision_se)
    # 停止 BGM
    Audio.bgm_stop
    # 重置测量游戏时间用的画面计数器
    Graphics.frame_count = 0
    # 生成各种游戏对像
    $game_temp          = Game_Temp.new
    $game_system        = Game_System.new
    $game_switches      = Game_Switches.new
    $game_variables     = Game_Variables.new
    $game_self_switches = Game_SelfSwitches.new
    $game_screen        = Game_Screen.new
    $game_actors        = Game_Actors.new
    $game_party         = Game_Party.new
    $game_troop         = Game_Troop.new
    $game_map           = Game_Map.new
    $game_player        = Game_Player.new
    # 设置初期同伴位置
    $game_party.setup_starting_members
    # 设置初期位置的地图
    $game_map.setup($data_system.start_map_id)
    # 主角向初期位置移动
    $game_player.moveto($data_system.start_x, $data_system.start_y)    
    # 刷新主角
    $game_player.refresh
    # 执行地图设置的 BGM 与 BGS 的自动切换
    $game_map.autoplay
    # 刷新地图 (执行并行事件)
    $game_map.update
    # 切换地图画面
    $scene = Scene_Map.new
  end


  #--------------------------------------------------------------------------
  # ● 命令 : 教程
  #--------------------------------------------------------------------------
  def command_tutorial
    
    # 演奏确定 SE
    $game_system.se_play($data_system.decision_se)
    # 停止 BGM
    Audio.bgm_stop
    # 重置测量游戏时间用的画面计数器
    Graphics.frame_count = 0
    # 生成各种游戏对像
    $game_temp          = Game_Temp.new
    $game_system        = Game_System.new
    $game_switches      = Game_Switches.new
    $game_variables     = Game_Variables.new
    $game_self_switches = Game_SelfSwitches.new
    $game_screen        = Game_Screen.new
    $game_actors        = Game_Actors.new
    $game_party         = Game_Party.new
    $game_troop         = Game_Troop.new
    $game_map           = Game_Map.new
    $game_player        = Game_Player.new
    
    
    # 设置初期同伴位置
    $game_party.setup_starting_members
    
    
    $scene = Scene_Load_Bar.new(0,24,27,21)
    
    # 设置初期位置的地图
    $game_map.setup(24)
    # 主角向初期位置移动
    $game_player.moveto(27, 21)
    # 刷新主角
    $game_player.refresh
    # 执行地图设置的 BGM 与 BGS 的自动切换
    $game_map.autoplay
    # 刷新地图 (执行并行事件)
    $game_map.update
    # 切换地图画面
    $scene = Scene_Map.new
  end
  #--------------------------------------------------------------------------
  # ● 命令 : 继续
  #--------------------------------------------------------------------------
  def command_continue
    # 继续无效的情况下
    unless @continue_enabled
      # 演奏无效 SE
      $game_system.se_play($data_system.buzzer_se)
      return
    end
    # 演奏确定 SE
    $game_system.se_play($data_system.decision_se)
    # 切换到读档画面
   # $scene = Scene_Load_Ex.new
     load_file_initialize
    #if ! @force_back or @force_back == nil
     load_file_main
     
     #p $game_map.id
     
     $scene = Scene_Map.new
     
     Graphics.update
     efs_title_update
     
     
  end
  #--------------------------------------------------------------------------
  # ● 命令 : 历史战役
  #--------------------------------------------------------------------------
  def command_historical_battle
    # 演奏确定 SE
    $game_system.se_play($data_system.decision_se)
     p "historical battle"
  end
  
  #--------------------------------------------------------------------------
  # ● 命令 : 自定义战斗
  #--------------------------------------------------------------------------
  def command_custom_battle
    # 演奏确定 SE
    $game_system.se_play($data_system.decision_se)
    
    
  choose_map_main
  map_info = @map_info
  #如果选择随机
  if ! @force_back and map_info[0] == -1
    make_random_efs_game
    return
  end
    
  
  if ! @force_back or @force_back == nil
    custom_battle_main(0,@map_info[1],@map_info[2])
    team_selected_troops = @selected_units
    if ! @force_back or @force_back == nil
      custom_battle_main(1,@map_info[1],@map_info[2])
      enermy_selected_troops = @selected_units
      
      if ! @force_back or @force_back == nil
        choose_hero_main
        selected_hero = @selected_hero
        
        if ! @force_back or @force_back == nil
        team_army = Game_Army_Slg.new(0)
        enermy_army = Game_Army_Slg.new(1)
        team_army.create_empty_army
        enermy_army.create_empty_army

        
        team_army.load_twoD_Array(team_selected_troops,selected_hero)
        enermy_army.load_twoD_Array(enermy_selected_troops)
       # 切换地图画面
      #
        team_army.set_groups_name
        $custom_battle_next_fighter_team = team_army
        $custom_battle_next_fighter_enermy = enermy_army
        $custom_battle_next_map_id = map_info[0]
        
    # 停止 BGM
        Audio.bgm_stop
        
        
    # 重置测量游戏时间用的画面计数器
        Graphics.frame_count = 0
    # 生成各种游戏对像
        $game_temp          = Game_Temp.new
        $game_system        = Game_System.new
        $game_switches      = Game_Switches.new
       $game_variables     = Game_Variables.new
        $game_self_switches = Game_SelfSwitches.new
        $game_screen        = Game_Screen.new
        $game_actors        = Game_Actors.new
        $game_party         = Game_Party.new
        $game_troop         = Game_Troop.new
        $game_map           = Game_Map.new
        $game_player        = Game_Player.new
    # 设置初期同伴位置
        $game_party.setup_starting_members
        
        
        
    # 设置初期位置的地图
        $game_map.setup(19)
    # 主角向初期位置移动
        $game_player.moveto(0, 0)
    # 刷新主角
        $game_player.refresh
    # 执行地图设置的 BGM 与 BGS 的自动切换
        $game_map.autoplay
        
        
        
        
    # 刷新地图 (执行并行事件)
        $game_map.update
    # 切换地图画面
        $scene = Scene_Map.new
      
         # $scene = Scene_Map.new
          #efs_title_main
          
         else # fourth
        @force_back = false
        Graphics.update
        efs_title_update
        end   
          
           
      else # third
      @force_back = false
      Graphics.update
      efs_title_update
      end   
    else # second
    @force_back = false
    Graphics.update
    efs_title_update
    end
  
   else #1st
     @force_back = false
     Graphics.update
     efs_title_update
   end 
    
  end
  
  #--------------------------------------------------------------------------
  # ● 命令 : 设置
  #--------------------------------------------------------------------------
  def command_setting
    # 演奏确定 SE
    $game_system.se_play($data_system.decision_se)
    p "setting"
  end
  #--------------------------------------------------------------------------
  # ● 命令 : 退出
  #--------------------------------------------------------------------------
  def command_shutdown
    # 演奏确定 SE
    $game_system.se_play($data_system.decision_se)
    # BGM、BGS、ME 的淡入淡出
    Audio.bgm_fade(800)
    Audio.bgs_fade(800)
    Audio.me_fade(800)
    # 退出
    $scene = nil
  end
  
  
  
  
  
  
  
  
  
  
  
  #--------------------------------------------------------------------------
  # ● 战斗测试
  #--------------------------------------------------------------------------
  def battle_test
    # 载入数据库 (战斗测试用)
    $data_actors        = load_data("Data/BT_Actors.rxdata")
    $data_classes       = load_data("Data/BT_Classes.rxdata")
    $data_skills        = load_data("Data/BT_Skills.rxdata")
    $data_items         = load_data("Data/BT_Items.rxdata")
    $data_weapons       = load_data("Data/BT_Weapons.rxdata")
    $data_armors        = load_data("Data/BT_Armors.rxdata")
    $data_enemies       = load_data("Data/BT_Enemies.rxdata")
    $data_troops        = load_data("Data/BT_Troops.rxdata")
    $data_states        = load_data("Data/BT_States.rxdata")
    $data_animations    = load_data("Data/BT_Animations.rxdata")
    $data_tilesets      = load_data("Data/BT_Tilesets.rxdata")
    $data_common_events = load_data("Data/BT_CommonEvents.rxdata")
    $data_system        = load_data("Data/BT_System.rxdata")
    # 重置测量游戏时间用的画面计数器
    Graphics.frame_count = 0
    # 生成各种游戏对像
    $game_temp          = Game_Temp.new
    $game_system        = Game_System.new
    $game_switches      = Game_Switches.new
    $game_variables     = Game_Variables.new
    $game_self_switches = Game_SelfSwitches.new
    $game_screen        = Game_Screen.new
    $game_actors        = Game_Actors.new
    $game_party         = Game_Party.new
    $game_troop         = Game_Troop.new
    $game_map           = Game_Map.new
    $game_player        = Game_Player.new
    # 设置战斗测试用同伴
    $game_party.setup_battle_test_members
    # 设置队伍 ID、可以逃走标志、战斗背景
    $game_temp.battle_troop_id = $data_system.test_troop_id
    $game_temp.battle_can_escape = true
    $game_map.battleback_name = $data_system.battleback_name
    # 演奏战斗开始 BGM
    $game_system.se_play($data_system.battle_start_se)
    # 演奏战斗 BGM
    $game_system.bgm_play($game_system.battle_bgm)
    # 切换到战斗画面
    $scene = Scene_Battle.new
  end


end
