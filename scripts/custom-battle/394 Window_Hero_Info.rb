#==============================================================================
# ■ Window_Help_Ex
#------------------------------------------------------------------------------
# 　结晶石的说明窗口。
#==============================================================================

class Window_Hero_Info < Window_Base
  #--------------------------------------------------------------------------
  # ● 初始化对像
  #--------------------------------------------------------------------------
  def initialize
    #w 420
    #h 150
    #ox 320-420/2 
    #oy 240+(240-150)/2 = 285
    super(110, 285, 420, 150)
    self.contents = Bitmap.new(width-32, height-32)
    self.contents.font.size = 12
    self.opacity = 0 #Scud 
    #self.contents.z - 901
    self.visible = false
    #@windowskin_name = RPG::Cache.windowskin("titleUseOnly")
    @troop_info = Sprite.new
    @troop_info.bitmap = RPG::Cache.title("hero_info")#+i.to_s)
    @troop_info.x = 110
    @troop_info.y = 285
    @troop_info.z = 900
    self.z = 901
  end
  #--------------------------------------------------------------------------
  # ● 设置文本
  #     text  : 窗口显示的字符串
  #     align : 对齐方式 (0..左对齐、1..中间对齐、2..右对齐)
  #--------------------------------------------------------------------------
  def set_text(id, align = 0)
   # p self.opacity
    if id == nil
      self.contents.clear
      return
    end
    
      # 再描绘文本
      self.contents.clear
      #基本信息
      self.contents.font.color = Color.new(218,193,125)
      self.contents.draw_text(0, 6, self.width - 40, 24, "姓名：", align)

      self.contents.font.color = Color.new(255,255,255)
      text = Figter_data::THE_NAME[id].clone
      self.contents.draw_text(52, 6, self.width - 40, 24, text, align)
       
      x = 0
      y = 3
      text = Figter_data::DESCRIPTION[id].clone
      i = 0
      #p text
# 为了方便、将 "\\\\" 变换为 "\000" 
      text.gsub!(/\\\\/) { "\000" }
      # "\\C" 变为 "\001" 、"\\G" 变为 "\002"
      text.gsub!(/\\[Cc]\[([0-9]+)\]/) { "\001[#{$1}]" }
      text.gsub!(/\\[Gg]/) { "\002" }      
      while ((c = text.slice!(/./m)) != nil)
        if c == "\000"
          # 还原为本来的文字
          c = "\\"
        end
        # \C[n] 的情况下
        if c == "\001"
          # 更改文字色
          text.sub!(/\[([0-9]+)\]/, "")
          color = $1.to_i
          if color >= 0 and color <= 7
            self.contents.font.color = text_color(color)
          end
          # 下面的文字
          next
        end
      #for i in 0...text.size
        # 另起一行文字的情况下
        if c == "\n" or i > 30
          i = 0
          # 刷新选择项及光标的高
          # y 加 1
          y += 1
          x = 0
          # 移动到选择项的下一行
          # 下面的文字
          next
        end
        # 描绘文字
        self.contents.draw_text(4 + x, 12 * y, 40, 32, c)
        #p 1
        i+=1
        # x 为要描绘文字的加法运算
        x += self.contents.text_size(c).width
      end

     # end
      
    
      
      
      
      @align = align
      @actor = nil
      #self.visible = true
  end
    
  #--------------------------------------------------------------------------
  # ● IDK
  #--------------------------------------------------------------------------
    
    
  def contents_opacity=(opacity)
    @troop_info.opacity=opacity
  end
  def dispose
    @troop_info.dispose
    super
  end


  
  
  
end
