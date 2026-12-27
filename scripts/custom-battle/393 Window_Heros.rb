#==============================================================================
# ■ Window_Item
#------------------------------------------------------------------------------
# 　显示可以装备的回路。
#==============================================================================
class Window_Heros< Window_Base

  #--------------------------------------------------------------------------
  # ● 定义实例变量
  #--------------------------------------------------------------------------
  attr_reader   :index                    # 光标位置

  NUM_HEROS = 5

  def dispose
    for i in 0...NUM_HEROS
    @hero_list_base[i].dispose
    @hero_icon[i].dispose
    end
    @cursor.dispose
    @help_window_hero.dispose
    super
  end
  def x=(x)

    for i in 0...NUM_HEROS
    
    @hero_list_base[i].x = 320 - NUM_HEROS * 64 / 2 + i*64 + x
    #p i,@hero_list_base[i].x
    @hero_icon[i].x = 320 - NUM_HEROS * 64 / 2 + i*64 + x
    end
    @cursor.x = @hero_icon[@index].x - 5
    
    super(x)
  end
  def x
    return super
  end
  def y=(y)
    for i in 0...NUM_HEROS
    @hero_list_base[i].y = y + 240 - 64/2 
    @hero_icon[i].y = y + 240 - 64/2 
    end
    @cursor.y = @hero_icon[@index].y + 64/2 - 7
    #p @hero_list_base[0].y, y
    super(y)
  end
  def z=(z)
    for i in 0...NUM_HEROS
    @hero_list_base[i].z = z
    @hero_icon[i].z = z
    end
    @cursor.z = z
    super(z)
  end
  def visible=(visible)
    for i in 0...NUM_HEROS
    @hero_list_base[i].visible=visible
    @hero_icon[i].visible=visible
    end
    @cursor.visible=visible
    @help_window_hero.visible=visible
    super(visible)
  end
  def contents_opacity=(opacity)
    for i in 0...NUM_HEROS
    @hero_list_base[i].opacity=opacity
    @hero_icon[i].opacity=opacity
    end
    @cursor.opacity=opacity
    #@help_window_hero.opacity=opacity
   #p @hero_list_base[0].opacity
    super(opacity)
  end
#--------------------------------------------------------------------------
  # ● 初始化对像
  #     actor : 角色
  #--------------------------------------------------------------------------
  def initialize
    #data
    @item_max = NUM_HEROS
    @index = 0
    @all_hero = Figter_data::ALL_HERO    
    
    
    @help_window_hero = Window_Hero_Info.new
    @hero_list_base = []
    @hero_icon = []
    for i in 0...NUM_HEROS
    #64*64
    @hero_list_base[i] = Sprite.new
    @hero_list_base[i].bitmap = RPG::Cache.title("big_unit_base")
    @hero_list_base[i].x = 320 - NUM_HEROS * 64 / 2 + i*64 #origin_x     #+ 
    @hero_list_base[i].y = 240 - 64/2  #origin_y     #+ 64
    
    @hero_icon[i]  = Sprite.new
    name = i < @all_hero.size ? Figter_data::CHARACTER_NAME[@all_hero[i]] : "empaty"
    @hero_icon[i].bitmap = RPG::Cache.icon(name+"-hero")
    @hero_icon[i].x = 320 - NUM_HEROS * 64 / 2 + i*64 #origin_x     #+ 
    @hero_icon[i].y = 240 - 64/2  #origin_y     #+ 64
    
    end
    @cursor = Sprite_Cursor.new
    @cursor.x = @hero_list_base[0].x + 10
    @cursor.y = @hero_list_base[0].y + 64/2
    @cursor.visible = true
    
    super(0, 0, 0, 0)
    self.opacity = 0
    self.active = true
    
  end
  #--------------------------------------------------------------------------
  # ● 活动窗口用原始x y坐标
  #--------------------------------------------------------------------------  
  def origin_x
    return 0
  end
  def origin_y
    return 0
  end

  

#--------------------------------------------------------------------------
  # ● 刷新画面
  #--------------------------------------------------------------------------
  def update
    super
    @cursor.update
    @cursor.x = @hero_icon[@index].x - 5 #+ 10
    
    # 可以移动光标的情况下
    if self.active and @item_max >= 0 and @index >= 0
      # 方向键下被按下的情况下
      if Input.repeat?(Input::RIGHT)
        # 光标向下移动
        $game_system.se_play($data_system.cursor_se)
        @index = (@index+1+@item_max) % @item_max if @item_max != 0
       # refresh
       #@help_window_hero.set_text(now_selected_hero)
       update_help
      end
      # 方向键上被按下的情况下
      if Input.repeat?(Input::LEFT)
        # 光标向上移动
        $game_system.se_play($data_system.cursor_se)
        @index = (@index-1+@item_max) % @item_max if @item_max != 0
       # refresh
      # @help_window_hero.set_text(now_selected_hero)
      update_help
      end
    
      
    end
    # 刷新帮助文本 (update_help 定义了继承目标)
    if self.active and @help_window_hero != nil and @ajsdgfshfaasdajklshfa == nil
      update_help
      @ajsdgfshfaasdajklshfa = true
    end
    
    
  end
  
  #--------------------------------------------------------------------------
  # ● 帮助窗口的设置
  #     help_window : 新的帮助窗口
  #--------------------------------------------------------------------------
  def help_window=(help_window)
    @help_window_hero = help_window
    # 刷新帮助文本 (update_help 定义了继承目标)
    if self.active and @help_window_hero != nil
      update_help
    end
  end
  #--------------------------------------------------------------------------
  # ● 刷新帮助文本
  #--------------------------------------------------------------------------
  def update_help
    #鸡巴
    @help_window_hero.set_text(now_selected_hero)
    
  end
  def now_selected_hero
    return @all_hero[@index]
  end

end
