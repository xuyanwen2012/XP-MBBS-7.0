module Equips_data
  
@data_id = 2
ICON[@data_id] = "icon_1280"
NAME[@data_id] = "测试刀"
DISCRIPTION[@data_id] = "测试用的刀，非常坚固，非常OP"
PRICE[@data_id] = 999
#类型：   1.甲 2.盾 3.近战武器  4.远程武器 5.马
TYPE[@data_id] =  3         
#限制：只有特定兵种才能装，nil都能装
LIMIT[@data_id] = nil

#防具类， 都是加成
AMMOR_HP[@data_id] = 0
SHD_HP[@data_id] = 0
LIVE_CHANCE[@data_id] = 0
MOVEMENT_SPEED[@data_id] = 0

CRITICAL[@data_id] = 0

BASE_ATK[@data_id] = 9999
BRO_ATK[@data_id] = 0
S_BASE_ATK[@data_id] = 0 
S_BRO_ATK[@data_id] = 0
ANTI_CAV[@data_id] = 0
ANTI_INF[@data_id] = 0

ATK_FR[@data_id] = 0

ACCURATCY[@data_id] = 0
ENGAGE_RANGE[@data_id] = 0 
AMMO_MAX[@data_id] = 0



MORALE[@data_id] = 0





end

