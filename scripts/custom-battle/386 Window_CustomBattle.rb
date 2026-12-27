#==============================================================================
# ■ Window_Title_Command
#------------------------------------------------------------------------------
# 　标题的主菜单。
#==============================================================================
class Window_CustomBattle < Window_Base
  attr_reader   :index
  attr_reader   :v_index
  attr_reader   :slide_over   #滚动结束
  attr_reader   :item_max
  attr_reader   :second_index
  #start load option exit
  #--------------------------------------------------------------------------
  # ● 初始化对像
  #     actor : 角色
  #--------------------------------------------------------------------------
  def initialize(index=0,team_num = 5,spots_num = 10,player_or_enermy = 0)
    @index = index
    @v_index = 0
    @player_or_enermy = player_or_enermy
    
    #@file_name
    
    #选项背景
    @button_base = Sprite.new
      if player_or_enermy == 0
       @button_base.bitmap = RPG::Cache.title("selected-unites-base")
      else
      @button_base.bitmap = RPG::Cache.title("selected-unites-e-base")
      end        
    
    @button_base.x = origin_x
    @button_base.y = origin_y
    
    @finish_button = Sprite.new
      #if player_or_enermy == 0
    @finish_button.bitmap = RPG::Cache.title("bottom-button-1-basic")
     # else
    #  @finish_button.bitmap = RPG::Cache.title("bottom-button-1-basic-e")
     # end        
    
    @finish_button.x = origin_x + 16
    @finish_button.y = origin_y + 187
    
    @able = []
    
    @max_row = 2
    @bottom_buttons = []
    @max_item_row_2 = 3
    @delete_button = Sprite.new
    @delete_button.bitmap = RPG::Cache.title("bottom-button-2-basic")
    @delete_button.x = origin_x
    @delete_button.y = origin_y
    @empty_button = Sprite.new
    @empty_button.bitmap = RPG::Cache.title("bottom-button-3-basic")
    @empty_button.x = origin_x
    @empty_button.y = origin_y
    
    @bottom_buttons.push @finish_button
    @bottom_buttons.push @delete_button
    @bottom_buttons.push @empty_button
    
    @second_index = @index
    
    @cur_back = []
    @text_list = []

    @groups = []
    @group_text = []
    
    @icons = []
    @selected_units = []
    for i in 0..team_num-1
      @selected_units[i]=[]
    end
    
    adj_x = 0
     adj_y = 0
    #光标
    
    @group_max = 5
    @item_max = spots_num #=========================================
    for i in 0...@item_max
      @icons[i] = Sprite.new
      @cur_back[i] = Sprite.new
      #if player_or_enermy == 0
       @cur_back[i].bitmap = RPG::Cache.title("unit-base-highlight")#+i.to_s)
      #else
      # @cur_back[i].bitmap = RPG::Cache.title("unit-base-highlight")#+i.to_s)
      #end
      if i == 5 
      adj_y = 43 
      adj_x = -5
      end
        @cur_back[i].x = origin_x + 56+43*(i+adj_x)
        @cur_back[i].y = origin_y + 98 + adj_y
        @icons[i].x = origin_x + 56+43*(i+adj_x)
        @icons[i].y = origin_y + 98 + adj_y
      end
      #teams
    for i in 0..@group_max-1
    @groups[i]= Sprite.new
      if @player_or_enermy == 0
       @groups[i].bitmap = RPG::Cache.title("team-basic")#+i.to_s)
      else
       @groups[i].bitmap = RPG::Cache.title("enermy-basic")#+i.to_s)
      end    
    
    @groups[i].x = origin_x + 16 + i*(56+3)
    @groups[i].y = origin_y + 49 
    @group_text[i]= Sprite.new
    @group_text[i].bitmap = RPG::Cache.title("group"+(i+1).to_s)
    @group_text[i].x = origin_x + 16 + i*(56+3) 
    @group_text[i].y = origin_y + 49 
    @able[i] = true
    end  
    
      
    for i in team_num..@group_max-1
      disable_item(i)
    end  
      
    super(0, 0, 0, 0)
    self.opacity = 0
    self.active = true
  end
  def origin_x
    return 271
  end
  def origin_y
    return 205
  end
  #--------------------------------------------------------------------------
  # ● 一些方法的重载
  #--------------------------------------------------------------------------  
  def dispose 
    @button_base.dispose
    @delete_button.dispose
    @empty_button.dispose
    @finish_button.dispose
    for i in 0...@item_max
      @cur_back[i].dispose
      @icons[i].dispose
    end
    for i in 0..@group_max-1
    @groups[i].dispose
    @group_text[i].dispose
    end 
    super
  end
  
  def z=(z)
    super(z)
    @delete_button.z=z+1
    @empty_button.z=z+1
    @button_base.z=z
    @finish_button.z=z+5
    for i in 0...@item_max
      @cur_back[i].z=z+1
      @icons[i].z=z+4
    end
    for i in 0..@group_max-1
    @groups[i].z=z+1
    @group_text[i].z=z+2
    end  
  end
  def x=(x)
    super(x)
    adj_x = 0
    @button_base.x=x+origin_x
    @delete_button.x=x+origin_x
    @empty_button.x=x+origin_x
    @finish_button.x=x+origin_x+15
    for i in 0...@item_max
      #@cur_back[i].x=x+origin_x
      if i == 5 
      #adj_y = 43 
      adj_x = -5
      end
        @cur_back[i].x = origin_x + 56+43*(i+adj_x) + x
        @icons[i].x = origin_x + 56+43*(i+adj_x) + x + 5
        #
    end
    for i in 0..@group_max-1
    @groups[i].x=x + 16 + i*(56+3) + origin_x
    @group_text[i].x=x + 16 + i*(56+3) + origin_x
    end  
  end #
  
  def y=(y)
    super(y)
    adj_y = 0
    @button_base.y=y
    @delete_button.y=y
    @empty_button.y=y 
    @finish_button.y=y+origin_y-15 #+190
    for i in 0...@item_max
      if i == 5 
      adj_y = 43 
      #adj_x = -5
      end
        @cur_back[i].y = 98 + adj_y + y
        @icons[i].y = 98 + adj_y + y + 5
    end
    for i in 0..@group_max-1
    @groups[i].y=y + 49
    @group_text[i].y=y + 49
    end  
  end  
  def visible=(visible)
    super(visible)
    @button_base.visible = visible
    @delete_button.visible = visible
    @empty_button.visible = visible
    @finish_button.visible = visible
    for i in 0...@item_max
      @cur_back[i].visible = visible
       @icons[i].visible = visible
    end
    for i in 0..@group_max-1
    @groups[i].visible = visible
    @group_text[i].visible = visible
    end  
  end
  def contents_opacity=(opacity)
    super(opacity)
    @button_base.opacity = opacity
    @delete_button.opacity = opacity
    @empty_button.opacity = opacity
    @finish_button.opacity = opacity
    for i in 0...@item_max
      @cur_back[i].opacity = opacity
      @icons[i].opacity = opacity
    end
    for i in 0..@group_max-1
    @groups[i].opacity = opacity
    @group_text[i].opacity = opacity
    end  
  end
  def index=(index)
    @index=index
  end
  def disable_item(i)
    @able[i] = false
      if @player_or_enermy == 0
       @groups[i].bitmap = RPG::Cache.title("team-disable")#+i.to_s)
      else
       @groups[i].bitmap = RPG::Cache.title("enermy-disable")#+i.to_s)
      end      
    
    @group_text[i].bitmap = RPG::Cache.title("group"+(i+1).to_s+"-d")
  end

  def back_normal(index)
    #p index
   if @v_index == 0 
      if index != -1
        if @player_or_enermy == 0
         @groups[index].bitmap = RPG::Cache.title("team-basic")#+i.to_s)
        else
         @groups[index].bitmap = RPG::Cache.title("enermy-basic")#+i.to_s)
        end              
       
       @group_text[index].bitmap = RPG::Cache.title("group"+(index+1).to_s)
      end
     @second_index = -1
     for i in 0..@max_item_row_2-1
        @bottom_buttons[i].bitmap = RPG::Cache.title("bottom-button-"+(i+1).to_s+"-basic")#+i.to_s)
     end
    else
     @bottom_buttons[index].bitmap = RPG::Cache.title("bottom-button-"+(index+1).to_s+"-basic")#+i.to_s)
    end 
  end
  #--------------------------------------------------------------------------
  # ● 更新光标矩形
  #--------------------------------------------------------------------------
  def update_cursor_rect
    if @v_index == 0
      # 光标位置不满 0 的情况下
      if @index < 0
        for i in 0...@item_max
          back_normal(i)
        end
        return
      end
        if @player_or_enermy == 0
         @groups[@index].bitmap = RPG::Cache.title("team-highlight")#+i.to_s)
        else
         @groups[@index].bitmap = RPG::Cache.title("enermy-highlight")#+i.to_s)
        end        
      
      @group_text[@index].bitmap = RPG::Cache.title("group"+(index+1).to_s+"-l")
    else #level 2
      
      if @second_index < 0
        for i in 0..@max_item_row_2-1
          back_normal(i)
        end
        return
      end
      #p @index,@second_index
     # @second_index%=2
      @bottom_buttons[@second_index].bitmap = RPG::Cache.title("bottom-button-"+(@second_index+1).to_s+"-l")#+i.to_s)

      
      
      
      
    end
  end
  #--------------------------------------------------------------------------
  # ● 刷新画面
  #--------------------------------------------------------------------------
  def update
    if self.active
      if Input.repeat?(Input::DOWN)
        $game_system.se_play($data_system.cursor_se)
       
        @v_index = (@v_index+1)%@max_row
        #@last_index = @index
        if @v_index == 0
           #back_normal(@second_index)
          @second_index = -1
          for i in 0..@max_item_row_2-1
          back_normal(i)
          end
        else
          #back_normal(@index)
          @second_index = 1
          #@index%=@max_item_row_2
           if @player_or_enermy == 0
           @groups[@index].bitmap = RPG::Cache.title("team-basic")#+i.to_s)
          else
           @groups[@index].bitmap = RPG::Cache.title("enermy-basic")#+i.to_s)
          end         
        end  
        refresh
      end
      
      if Input.repeat?(Input::UP)
        $game_system.se_play($data_system.cursor_se)
        #back_normal(@index)
        @v_index = (@v_index-1)%@max_row
       # @last_index = @index
        if @v_index == 0
           #back_normal(@second_index)
          @second_index = -1
          for i in 0..@max_item_row_2-1
          back_normal(i)
          end
        else
          #back_normal(@index)
          @second_index = 1
          #@index%=@max_item_row_2
           if @player_or_enermy == 0
           @groups[@index].bitmap = RPG::Cache.title("team-basic")#+i.to_s)
          else
           @groups[@index].bitmap = RPG::Cache.title("enermy-basic")#+i.to_s)
          end              
        end  
        refresh
      end
    if @v_index == 0
      # 方向键左被按下的情况下
      if Input.repeat?(Input::RIGHT)
        $game_system.se_play($data_system.cursor_se)
        back_normal(@index)
        @index = (@index+1)%@group_max
        until @able[@index]
          @index = (@index+1)%@group_max
        end
        refresh
      end
      # 方向键右被按下的情况下
      if Input.repeat?(Input::LEFT)
        $game_system.se_play($data_system.cursor_se)
        back_normal(@index)
        @index = (@index+@item_max-1)%@group_max
        until @able[@index]
          @index = (@index+@item_max-1)%@group_max
        end
        refresh
      end
    else # level 2
      # 方向键左被按下的情况下
      if Input.repeat?(Input::RIGHT)
        $game_system.se_play($data_system.cursor_se)
        back_normal(@second_index)
        @second_index = (@second_index+1)%@max_item_row_2
        #p @second_index
        refresh
      end
      # 方向键右被按下的情况下
      if Input.repeat?(Input::LEFT)
        $game_system.se_play($data_system.cursor_se)
        back_normal(@second_index)
        @second_index = (@second_index-1)%@max_item_row_2
        refresh
      end
    end   # @v_index == 0
      
      

      
      
      
    end    
    
      update_cursor_rect #if @slide_over
  end
  #--------------------------------------------------------------------------
  # ● 获取东西
  #--------------------------------------------------------------------------
  def item_num(index = @index)
    return @selected_units[@index].size
  end
  def set_units(a) 
    @selected_units = a
  end  
  #--------------------------------------------------------------------------
  # ● 更新内容
  #--------------------------------------------------------------------------
  def refresh
    for i in 0...@item_max
      @icons[i].bitmap = nil
    end
    
    for i in 0..@selected_units[@index].size-1
      @icons[i].bitmap = RPG::Cache.icon(Figter_data::CHARACTER_NAME[@selected_units[@index][i]]) 
      #p Figter_data::CHARACTER_NAME[twoArray[@index][i]]
    end
    
  end
  
  #--------------------------------------------------------------------------
  # ● 删除士兵
  #--------------------------------------------------------------------------
  def delete_last_troop
    @selected_units[@index].pop
    refresh
  end
  #--------------------------------------------------------------------------
  # ● 清空士兵
  #--------------------------------------------------------------------------  
  def empty_troops
    @selected_units[@index]=[]
    refresh
  end
  
  
  
end
