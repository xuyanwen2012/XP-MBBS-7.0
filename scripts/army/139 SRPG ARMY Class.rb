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
  attr_reader   :event_id
  attr_reader   :player_team             # 属于玩家方吗？
  attr_reader   :member                   # 士兵
  attr_reader   :morale                   # 士气
  attr_reader   :member_max
  
  attr_reader   :drop_item_id
  attr_reader   :num_figter_while_begin
  attr_accessor :hidden                   # 隐藏标志
  
  attr_accessor   :moved                    # 行动过了
  attr_accessor   :states
  attr_accessor  :skills

  attr_accessor   :character_name
  attr_accessor   :the_name
  attr_accessor   :target
  
  attr_accessor   :actor
  
  #--------------------------------------------------------------------------
  # ● 初始化对像
  #  event： 这个军队对应的地图上的事件object
  #  team： 这个军队属于哪个队伍的， 0 代表玩家队， 1 代表敌人队伍
  #--------------------------------------------------------------------------
  def initialize(team)
    @player_team = team ==  0 ? true : false
    
    #@character_name =  ""
    @the_name        = ""
    @actor = nil
    
    @skills = []
    
    #战俘列表
    @prisoners = []
    
    #普通移动Type
    # 1:接近 2:从XY到XY 3:固定
    @normal_move_type = 1
    @move_orgin_x = 0,@move_orgin_y = 0
    @move_goal_x = 0, @move_goal_y = 0
    #遇敌移动Type
    #1 一直追 2：范围内追 3：在原范围内追 4：逃跑 5：停止
    @encounter_enermy_move_type = 1
    @temp_orgin_x,@temp_orgin_y = 0,0
    #警戒条件
    #R: 范围
    @encounter_range = 0#mv+mv/2
    
    
    @hidden = false
    
    # 初始化data
    
    
    @moved = false

    @member_max = 20
    #状态
    @states = []
    @current_action = Game_BattleAction.new
    @target = nil
    @did_all_retreat = false
    #srpg_refill
    
    
    @army_const_state_list = []

    
    #掉落物事件ID
    @drop_item_id = nil
    
    
    @describition = "这是驰骋在大陆上的一只战团"
    
  end
  
  
  
  
  def srpg_refill
    @num_figter_while_begin = base_member_size
    @moved = false
    @morale = calculate_avg_morale
    
    
    
  end  
  
  def set_move_infomation(m_type,e_type,range,from_x = 0,from_y = 0,to_x = 0,to_y = 0)
  @normal_move_type = m_type
  @move_orgin_x,@move_goal_x = from_x,from_y
  @move_goal_x,@move_goal_y = to_x,to_y
  @encounter_enermy_move_type = e_type
  @encounter_range = range
  end
  
  
  
  #设置事件
  def assign_event(event)
    @event = event
    @event_id = @event.id
    @event.character_name = @character_name if @character_name != nil
  end  
  
  def set_actor(actor)
    @actor = actor
    @skills = actor.skills
    
  end
  
  #是否团灭？
  def all_dead?
    @member.each do|group|
      return false unless group.get_all_dead
    end  
      return true
  end  

  #-----<移动力>---------------------
  def mv
    
    num = 0
    sum=0
    @member.each do|group|
      group.fighter.each do|f|
        sum += f.movement_speed
        num+=1
      end  
    end   
    
    return ((sum)/num).round
    
    
    #return 5
  end
  
  #-----<射程>-----------------------
  def range
    return 1
  end
  
  #-----<基本人数>-----------------------
  def base_member_size
    sum=0
    @member.each do|group|
      group.fighter.each do|f|
        sum+=1
      end  
    end   
    return sum
  end
  #-----<战斗力>-----------------------
  def get_battle_effective
    sum = 0
    @member.each do|group|
      next if group.get_all_dead
      num = group.calculate_effective
      sum+= num
      
    end  
    return sum.round*10
  end
  
 #-----<存活人数>-----------------------
  def get_alive_num
    sum=0
    @member.each do|group|
      next if group.get_all_dead
      group.fighter.each do|f|
        next if f.dead?
        sum+=1
      end  
    end   
    return sum
  end  
 #-----<兵种概览>-----------------------
  def get_num_all_type(need_alive = false)
    sums = []
    for i in 1..8
    sums[i]=0
    end
    @member.each do|group|
      (next if group.get_all_dead) if need_alive
      group.fighter.each do|f|
        (next if f.dead?) if need_alive
        sums[f.label]+=1
      end  
    end   
    return sums
    
  end
  
  def restriction
    restriction_max = 0
    # 从当前附加的状态中获取最大的 restriction 
    for i in @states
      if $data_states[i].restriction >= restriction_max
        restriction_max = $data_states[i].restriction
      end
    end
    return restriction_max
  end  
  
  
  def skill_can_use?(id)
    #p @actor.id
    if @actor == nil
      return true
    else
      return @actor.skill_can_use?(id)
    end  
  end
  
  
  
  #--------------------------------------------------------------------------
  # ● 获取行动
  #--------------------------------------------------------------------------
  def actions
    return $data_enemies[35].actions
  end  
  #--------------------------------------------------------------------------
  # ● 获取当前的动作
  #--------------------------------------------------------------------------
  def current_action
    return @current_action
  end  
  
  #--------------------------------------------------------------------------
  # ● 逃跑
  #--------------------------------------------------------------------------
  def escape
    # 设置隐藏标志
    @hidden = true
    # 清除当前行动
    self.current_action.clear
  end  
  
  #--------------------------------------------------------------------------
  # ● 确定动作速度
  #--------------------------------------------------------------------------
  def make_action_speed
    @current_action.speed = agi + rand(10 + agi / 4)
  end
  #--------------------------------------------------------------------------
  # ● 存在判定
  #--------------------------------------------------------------------------
  def exist?
    return (not @hidden and get_alive_num > 0)
  end
  #--------------------------------------------------------------------------
  # ● HP 0 判定
  #--------------------------------------------------------------------------
  def hp0?
    return (not @hidden and get_alive_num == 0)
  end
  #--------------------------------------------------------------------------
  # ● 可以输入命令判定
  #--------------------------------------------------------------------------
  def inputable?
    return (not @hidden and restriction <= 1)
  end
  #--------------------------------------------------------------------------
  # ● 可以行动判定
  #--------------------------------------------------------------------------
  def movable?
    return (not @hidden and restriction < 4)
  end
  #--------------------------------------------------------------------------
  # ● 防御中判定
  #--------------------------------------------------------------------------
  def guarding?
    return (@current_action.kind == 0 and @current_action.basic == 1)
  end
  #--------------------------------------------------------------------------
  # ● 休止中判定
  #--------------------------------------------------------------------------
  def resting?
    return (@current_action.kind == 0 and @current_action.basic == 3)
  end
  
  
  #--------------------------------------------------------------------------
  # ● 简单思考
  #--------------------------------------------------------------------------  
  def think_easy(id)  
    
    actions = self.make_action
    if actions.size == 0
      # 移动function
      return
    else
      able_actions = []
    party_battler = []
    for party in $scene.armies.keys
    party_battler.push(party) if $scene.armies[party].player_team == self.player_team
    end    
      for action in actions
       # if action.kind == 0
          able_actions.push(AI_Actions.new(action,self.event_id,party_battler))
        #else
        #  if self.skill_can_use?(action.skill_id)
        #    able_actions.push(AI_Actions.new(action,self.event_id,party_battler))
        #  end
        #end
      end
      #---
      if able_actions.size == 0
        # 移动function
        return
      else
        for action in able_actions
          #p 666
          action.analyse
        end
        all_actions = []
        for action in able_actions
          p "action",action.score
          all_actions.push(action) unless action.score == 0
        end
        max_score = 0
        decide_action = nil
        
        
        all_actions.each{|wzj| (max_score = wzj.score;decide_action = wzj) if wzj.score>max_score}
        return if decide_action == nil
        
        
        $scene.start_action(decide_action)
        return
      end
    end
  end
  
  
  def decide_action
    return @decide_action
  end
  
  
  def think_normal

  end 

  
  #--------------------------------------------------------------------------
  # ● 生成行动
  #--------------------------------------------------------------------------
  def make_action
    return if self.restriction == 4
    # 抽取现在有效的行动
    available_actions = []
    for action in self.actions
      # 符合条件 : 添加本行动
      available_actions.push(action)
    end
    #p available_actions.size
    # 返回行动数组
    return available_actions
  end
  
  # 模拟普通攻击
  def simulate_attack(attacker)
      def_power = get_battle_effective
      atk_power = attacker.get_battle_effective
      #return 
      const = 50
      const_2 = (atk_power+0.0)/def_power*const/3
      p ((atk_power+0.0)/def_power*const-const+const_2).round
      return ((atk_power+0.0)/def_power*const-const+const_2).round
  end
  
  #--------------------------------------------------------------------------
  # ● 设置队伍名字
  #--------------------------------------------------------------------------
  def set_groups_name(names = ["第一队","第二队","第三队","第四队","第五队"])
    i = 0
    @member.each do|group|
      group.name = names[i]
      i+=1
    end   
    
  end  
  
  
  
  
  #
  
  def retreat_few_block_srpg
    add_const_state(7)
    #p mv
    Notification.post(@the_name + "在战斗中失利，已经撤退。")
    for i in 0...mv
       @event.move_backward 
    end
    
   
    
    
  end
    
    
  
end
