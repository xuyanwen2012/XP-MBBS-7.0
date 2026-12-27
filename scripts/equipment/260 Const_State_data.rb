module Const_State_data
  
@data_id = 0
ICON = []
NAME = []
DISCRIPTION = []




AMMOR_HP = []
SHD_HP = []
LIVE_CHANCE = []
MOVEMENT_SPEED = []

CRITICAL = []

BASE_ATK = []
BRO_ATK = []
S_BASE_ATK = []
S_BRO_ATK = []
ANTI_CAV = []
ANTI_INF = []

ATK_FR = []

ACCURATCY = []
ENGAGE_RANGE = []
AMMO_MAX = []


MORALE = []




#Const_State_data.get_num_state
def self.get_num_state
 return @data_id
end




def self.get_data_for_display(const_states = [])
  result = []
  number = 100
  const_states.each do |id|
    number *= AMMOR_HP[id] / 100.0
  end
  result.push number.round
  number = 100  
  const_states.each do |id|
    number *= LIVE_CHANCE[id] / 100.0
  end
  result.push number.round
  number = 100  
  const_states.each do |id|
    number *= CRITICAL[id] / 100.0
  end
  result.push number.round
  number = 100  
  const_states.each do |id|
    number *= BASE_ATK[id] / 100.0
  end
  result.push number.round
  number = 100  
  const_states.each do |id|
    number *= S_BASE_ATK[id] / 100.0
  end
  result.push number.round
  number = 100  
  const_states.each do |id|
    number *= ANTI_CAV[id] / 100.0
  end
  result.push number.round
  number = 100  
  const_states.each do |id|
    number *= ATK_FR[id] / 100.0
  end
  result.push number.round
  number = 100  
  const_states.each do |id|
    number *= ENGAGE_RANGE[id] / 100.0
  end
  result.push number.round
  #=========== di er pai
  number = 100  
  const_states.each do |id|
    number *= SHD_HP[id] / 100.0
  end
  result.push number.round  
  number = 100  
  const_states.each do |id|
    number *= MOVEMENT_SPEED[id] / 100.0
  end
  result.push number.round  
  number = 100  
  const_states.each do |id|
    number *= MORALE[id] / 100.0
  end
  result.push number.round  
  number = 100  
  const_states.each do |id|
    number *= BRO_ATK[id] / 100.0
  end
  result.push number.round  
  number = 100  
  const_states.each do |id|
    number *= S_BRO_ATK[id] / 100.0
  end
  result.push number.round  
  number = 100  
  const_states.each do |id|
    number *= ANTI_INF[id] / 100.0
  end
  result.push number.round  
  number = 100  
  const_states.each do |id|
    number *= ACCURATCY[id] / 100.0
  end
  result.push number.round  
  number = 100  
  const_states.each do |id|
    number *= AMMO_MAX[id] / 100.0
  end
  result.push number.round    
  return result
  
end





end

