#==============================================================================
# ■ Game_Enemy_Slg
#------------------------------------------------------------------------------
# 　处理部队的类。
#==============================================================================

class Game_Army_Slg
  #--------------------------------------------------------------------------
  # ● 定义实例变量
  #--------------------------------------------------------------------------
  attr_reader   :event                   # 事件
  attr_reader   :player_team             # 属于玩家方吗？
  attr_reader   :member                   # 士兵
  attr_reader   :morale                   # 士气
  attr_reader   :member_max
  

  attr_accessor   :moved                    # 行动过了
  attr_accessor   :states
  attr_accessor  :skills

  attr_accessor   :character_name
  attr_accessor   :the_name
  attr_accessor   :target
  
  attr_accessor   :prisoners
  
  #--------------------------------------------------------------------------
  # ● 算平均士气
  #--------------------------------------------------------------------------
  def calculate_avg_morale
    sum = 0
    num = 0
     @member.each do|group|
       next if group.get_all_dead
       sum += group.morale
       num+=1
     end  
     return if num == 0
    return sum/num
  end
  
  
  def gain_morale(num)
    @morale += num
    @morale = 100 if @morale >100
  end
  def lose_morale(num)
    @morale -= num
    @morale = 0 if @morale <0
    all_retreat if @morale <= 0
  end
  def get_morale
    return @morale
  end  
  def all_retreat
    return if @did_all_retreat
    @player_team ? Graphics.tips("我军全军崩溃！") : Graphics.tips("敌军全军崩溃！")
    @target.gain_morale(100)
    @member.each do|group|
      group.retreat
    end  
    @did_all_retreat = true
  end 
  
  #--------------------------------------------------------------------------
  # ● create empty army
  #--------------------------------------------------------------------------
  def create_empty_army
    @character_name =  ""
    @the_name        = ""
    group1 = []
    group2 = []
    group3 = []
    group4 = []
    group5 = []
    @group_one = EFS_Groups.new(group1)
    @group_two = EFS_Groups.new(group2)    
    @group_tree = EFS_Groups.new(group3)
    @group_four = EFS_Groups.new(group4)
    @group_five = EFS_Groups.new(group5)
    @member = [@group_one,@group_two,@group_tree,@group_four,@group_five]
  end
  
  

  #--------------------------------------------------------------------------
  # ● 添加士兵&& load预载队伍
  #--------------------------------------------------------------------------  
  def load_preset_army(data_id,overload = true)
    return if data_id == 0
    @character_name =  Army_data::CHARACTER_NAME[data_id]
    @the_name        = Army_data::THE_NAME[data_id]
    g1 = Army_data::GROUP1[data_id]
    g2 = Army_data::GROUP2[data_id]
    g3 = Army_data::GROUP3[data_id]
    g4 = Army_data::GROUP4[data_id]
    g5 = Army_data::GROUP5[data_id]
    group1 = []
    group2 = []
    group3 = []
    group4 = []
    group5 = []
    g1.each do|id|
      f = add_test_fighter(id)
      f.group = 1
      group1.push f
    end
    g2.each do|id|
      f = add_test_fighter(id)
      f.group = 2
      group2.push f
    end
    g3.each do|id|
      f = add_test_fighter(id)
      f.group = 3
      group3.push f
    end
    g4.each do|id|
      f = add_test_fighter(id)
      f.group = 4
      group4.push f
    end
    g5.each do|id|
      f = add_test_fighter(id)
      f.group = 5
      group5.push f
    end    
    if overload
    @group_one = EFS_Groups.new(group1)
    @group_two = EFS_Groups.new(group2)    
    @group_tree = EFS_Groups.new(group3)
    @group_four = EFS_Groups.new(group4)
    @group_five = EFS_Groups.new(group5)
    else
    @group_one = @member[0]
    @group_two = @member[1]    
    @group_tree = @member[2]
    @group_four = @member[3]
    @group_five = @member[4]
    @group_one.attach_fighters(group1)
    @group_two.attach_fighters(group2)   
    @group_tree.attach_fighters(group3)
    @group_four.attach_fighters(group4)
    @group_five.attach_fighters(group5)
    end
    @group_one.set_team(@player_team ? 1 : 2)
    @group_two.set_team(@player_team ? 1 : 2)
    @group_tree.set_team(@player_team ? 1 : 2)
    @group_four.set_team(@player_team ? 1 : 2)
    @group_five.set_team(@player_team ? 1 : 2)
    
    @member = [@group_one,@group_two,@group_tree,@group_four,@group_five]
    
    @group_one.set_army(self)
    @group_two.set_army(self)
    @group_tree.set_army(self)
    @group_four.set_army(self)
    @group_five.set_army(self)
    
    #initial morale
    @morale = calculate_avg_morale
    #p @morale
  end
  #添加士兵的helper method
  def add_test_fighter(id)
    is_cal =             Figter_data::IS_CAL[id]
    is_arc =             Figter_data::IS_ARC[id]
    is_hero =            Figter_data::SP_MAX[id] != nil
    is_obj =             Figter_data::IS_OBJ[id] != nil
    if is_hero
      hero = EFS_Hero.new(id)
      return hero
    elsif is_cal and is_arc
      return EFS_Missile_Horse.new(id)
    elsif is_arc
      return EFS_Missile_Infantry.new(id)
    elsif is_cal
      return EFS_Horseman.new(id)
    elsif is_obj
      return EFS_Object.new(id)
    else  
      return EFS_Infantry.new(id)
    end  
  end
  
  def avilable_groups
    sum = 0
    @member.each do|group|
      next if group.fighter.empty?
      sum += 1
    end   
    return sum
  end  
    
  #--------------------------------------------------------------------------
  # ●Load 2d Array
  #--------------------------------------------------------------------------
  def load_twoD_Array(array,hero = nil)
    list = [[],[],[],[],[]]
    for i in 0...array.size
      list[i] = array[i]
    end
    g1 = list[0]
    g2 = list[1]
    g3 = list[2]
    g4 = list[3]
    g5 = list[4]
    group1 = []
    group2 = []
    group3 = []
    group4 = []
    group5 = []
    
    if hero != nil
    group1.push add_test_fighter(hero)
    end
    
    g1.each do|id|
      f = add_test_fighter(id)
      f.group = 1
      group1.push f
    end
    g2.each do|id|
      f = add_test_fighter(id)
      f.group = 2
      group2.push f
    end
    g3.each do|id|
      f = add_test_fighter(id)
      f.group = 3
      group3.push f
    end
    g4.each do|id|
      f = add_test_fighter(id)
      f.group = 4
      group4.push f
    end
    g5.each do|id|
      f = add_test_fighter(id)
      f.group = 5
      group5.push f
    end    
    @group_one = EFS_Groups.new(group1)
    @group_two = EFS_Groups.new(group2)    
    @group_tree = EFS_Groups.new(group3)
    @group_four = EFS_Groups.new(group4)
    @group_five = EFS_Groups.new(group5)
    @group_one.set_team(@player_team ? 1 : 2)
    @group_two.set_team(@player_team ? 1 : 2)
    @group_tree.set_team(@player_team ? 1 : 2)
    @group_four.set_team(@player_team ? 1 : 2)
    @group_five.set_team(@player_team ? 1 : 2)
    @member = [@group_one,@group_two,@group_tree,@group_four,@group_five]
    @group_one.set_army(self)
    @group_two.set_army(self)
    @group_tree.set_army(self)
    @group_four.set_army(self)
    @group_five.set_army(self)
    #initial morale
    @morale = calculate_avg_morale
    #p @morale
    
  end
  #--------------------------------------------------------------------------
  # ●战前恢复
  #--------------------------------------------------------------------------
  def refill
    @did_all_retreat = false
    @member.each do|group|
      group.refill
    end  
    @morale = calculate_avg_morale
#    p (@morale.to_s+" "+player_team.to_s)
   end  



  def delete_all_dead
    @member.each do|group|
      group.delete_dead_fighters
    end 
  end  
  def set_target(t)
    @target = t
  end
  
  
  
end
