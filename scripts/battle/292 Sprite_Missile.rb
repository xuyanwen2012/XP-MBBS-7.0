#==============================================================================
# ■ Sprite_Character
#------------------------------------------------------------------------------
# 　角色显示用脚本。监视 Game_Character 类的实例、
# 自动变化脚本状态。
#==============================================================================

class Sprite_Missile < RPG::Sprite
  #--------------------------------------------------------------------------
  # ● 定义实例变量
  #--------------------------------------------------------------------------
  attr_accessor :arrow   
  attr_accessor :deleteable
  #--------------------------------------------------------------------------
  # ● 初始化对像
  #     viewport  : 查看端口
  #     arrow : 弓箭 (arrow)
  #--------------------------------------------------------------------------
  def initialize(viewport, arrow = nil)
    super(viewport)
    @arrow = arrow
    update
    @deleteable = false
  end
  #--------------------------------------------------------------------------
  # ● 更新画面
  #--------------------------------------------------------------------------
  def update
    super
    self.bitmap=RPG::Cache.character(@arrow.character_name,0) if  self.bitmap == nil
    if ! @arrow.arrived
        # 设置脚本的坐标
        self.x = @arrow.screen_x + self.bitmap.width/2 + 10
        self.y = @arrow.screen_y 
        #self.z = @arrow.direction == 2 ? 999 : 11
        self.z = 999
        self.ox = self.bitmap.width/2
        self.oy = self.bitmap.height/2
        self.angle = @arrow.angleX
        
    elsif ! @arrow.removed
        
      drop
      self.x = @arrow.screen_x - 22
      self.y = @arrow.screen_y - 64
      self.opacity = @arrow.opacity
      
    else  
      @deleteable = true
      self.bitmap = nil
    end   
    
    
  end
  
  
  def drop
    return if @droped
      self.angle = 0
      self.ox = 0
      self.oy = 0
      self.bitmap = RPG::Cache.character(@arrow.d_name,0)
      self.src_rect.set(rand(4)*100,(@arrow.direction/2-1)*100,100,100)
      self.x = @arrow.screen_x - 22
      self.y = @arrow.screen_y - 64
      self.z = 15
      @droped = true
  end

  
  
end
