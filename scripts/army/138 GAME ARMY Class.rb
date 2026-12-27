#==============================================================================
# ■ Game_Enemy_Slg
#------------------------------------------------------------------------------
# 　处理部队的类。（战略部分）
#==============================================================================

class Game_Army_Slg
  #--------------------------------------------------------------------------
  # ● 定义实例变量
  #--------------------------------------------------------------------------
  
  attr_accessor  :describition
  
  #--------------------------------------------------------------------------
  # ● 添加士兵
  #--------------------------------------------------------------------------
  def add_fighter(id,group = 0,num = 1)
    #p group
    for i in 0...num
      f = add_test_fighter(id)
      f.group = group
     @member[group].attach_fighters([f])
     
    end
  end
  #--------------------------------------------------------------------------
  # ● 治疗士兵
  #--------------------------------------------------------------------------
  def heal(amount = 0,group = -1)
    if group == -1
    @member.each do |group|
      group.heal(amount)
    end
    else
    @member[group].heal(amount)
    end
    
  end
  
  #--------------------------------------------------------------------------
  # ● 添加装备
  #--------------------------------------------------------------------------
  def equip(id,group = -1)
    if group == -1
      @member.each do |g|
        g.fighter.each do |f|
          f.equip(id)
        end  
      end  
    else
      @member[group].fighter.each do |f|
          f.equip(id)
      end  
      
    end  
      
      
    
  end
  
  #--------------------------------------------------------------------------
  # ● 添加状态
  #--------------------------------------------------------------------------
  def add_const_state(id,group = -1)
    return if @army_const_state_list.include?(id)
    @army_const_state_list.push id
    
    if group == -1
      @member.each do |g|
        g.add_const_state(id)
      end  
    else
      @member[group].add_const_state(id)
    end  
    calculate_const_state
    @morale = calculate_avg_morale
  end
  def remove_const_state(id,group = -1)
    
    @army_const_state_list.delete(id)
    
    if group == -1
      @member.each do |g|
        g.remove_const_state(id)
      end  
    else
      @member[group].remove_const_state(id)
    end  
    calculate_const_state
    @morale = calculate_avg_morale
  end
  
  def calculate_const_state
      @member.each do |g|
        g.calculate_const_state
      end
    #
  end  
  
  def get_const_states
      return @army_const_state_list
  end
  
  
  
  
end
