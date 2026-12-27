#==============================================================================
# ■ Sprite_Character
#------------------------------------------------------------------------------
# 　角色显示用脚本。监视 Game_Character 类的实例、
# 自动变化脚本状态。
#==============================================================================
class Game_Blood
  attr_accessor :fighter
  attr_accessor :real_x
  attr_accessor :real_y
  attr_reader   :rand_x
  attr_reader   :rand_y
  def initialize(fighter)
    @fighter = fighter
    @real_x = fighter.real_x #- 34
    @real_y = fighter.real_y 
    @rand_x =  rand(4)*100
    @rand_y = rand(4)*100
  end  
  def screen_x
    return (@real_x - $game_map.display_x + 3) / 4 + 16
  end
  def screen_y
    y = (@real_y - $game_map.display_y + 3) / 4 + 32
    return y 
  end
  
  
end

class Sprite_Blood < RPG::Sprite
  #--------------------------------------------------------------------------
  # ● 定义实例变量
  #--------------------------------------------------------------------------
  #attr_accessor :arrow         
  attr_reader :deleteable
  #--------------------------------------------------------------------------
  # ● 初始化对像
  #     viewport  : 查看端口
  #--------------------------------------------------------------------------
  def initialize(viewport,blood)
    super(viewport)
    @blood = blood
    self.opacity = 165
    self.z = 9
    self.ox = 50 
    self.oy = 75 
    self.bitmap=RPG::Cache.character("DROP_Blood",0)
    self.src_rect.set(blood.rand_x,blood.rand_y, 100, 100)
    
    @deleteable = false
    @disappear_time = Wzj::DEFAULT_BLOOD_DISAPPEAR_TIME
    @stop_count = 0
  end
  
  def drop_blood(blood)
    @blood = blood
    #self.opacity = 205
    self.zoom_x = 0
    self.zoom_y = 0
    
    self.opacity = 145
    self.z = 9
    self.bitmap=RPG::Cache.character("DROP_Blood",0)

   # rand_x = rand(4)*100
   # rand_y = rand(4)*100

    self.src_rect.set(blood.rand_x,blood.rand_y, 100, 100)
    self.ox = 50 
    self.oy = 75 
    
    
    update
  end  
  
  #--------------------------------------------------------------------------
  # ● 更新画面
  #--------------------------------------------------------------------------
  def update
    super
    #return if @blood == nil
    self.x = @blood.screen_x
    self.y = @blood.screen_y - 32

    if self.zoom_x  >= 1
      
      @stop_count+=1
      
      if @stop_count > @disappear_time
        @deleteable = true
      elsif @stop_count > @disappear_time - 40
        self.opacity -= 165/40
      end  
      return
    end  
      
    self.zoom_x += 0.03
    self.zoom_y += 0.03
      
  end
  
  

  
  
end
