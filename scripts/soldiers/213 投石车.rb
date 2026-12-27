module Figter_data
  
data_id = 23
#=====基本、模型信息==========
CHARACTER_NAME[data_id]  =  "0_Catapus"
ATK_SE[data_id] = "macebasic_0"
ATK_SE_NUM[data_id] = 3
DEF_SE[data_id] = "metal_on_wood_0"
DEF_SE_NUM[data_id] = 9
S_ATK_SE[data_id] = "macebasic_0"
S_ATK_SE_NUM[data_id] = 3
AMMO_NAME[data_id] = "Missile_Rock"
AMMO_D_NAME[data_id] = "DROP_Rock"
S_SHOOT_SE[data_id] = "ca_fire"
S_SHOOT_SE_NUM[data_id] = 3
S_PASSBY_SE[data_id] = "rock_whoosh_0"
S_PASSBY_SE_NUM[data_id] = 9
S_DROP_SE[data_id] = "axe_ground_0"
S_DROP_SE_NUM[data_id] = 3
S_FLY_TYPE[data_id] = 1
#=======类别=================
THE_NAME[data_id]  = "投石车"
IS_CAL[data_id]  =   false
IS_ARC[data_id]  =   true
HEAVY[data_id]  =    true 
LABEL[data_id] = 8
DESCRIPTION[data_id] = "赫西帝国投石车，攻城器械，配有燃烧弹的投石车对人或者对建筑都能造成毁灭性的伤害"
#==========属性==============
HP_MAX[data_id]  =   455
AMMOR_HP[data_id]  = 0
SHD_HP[data_id]  =   0
BASE_ATK[data_id]  =  5
BRO_ATK[data_id]  =  0
S_BASE_ATK[data_id] = 200
S_BRO_ATK[data_id]  = 75
ATK_SKILL[data_id] = 40
DEF_SKILL[data_id] = 35
ANTI_CAV[data_id]  = 0
ANTI_INF[data_id]  = 20
CHARGE_BOUN[data_id]=45
MORALE[data_id]  =   80   #100max
CRITICAL_HIT[data_id] = 0
EXPLOSION_SETTINGS[data_id] = [4,99,true] 
#(范围,动画ID,是否留垃圾
                                      
ATK_FR[data_id] = 145
ATK_RANGE[data_id]  =  1
ENGAGE_RANGE[data_id]  =  17
ENGAGE_RANGE_MIN[data_id]  =  5
MOVEMENT_SPEED[data_id]  =  0.5
ACCURATCY[data_id]  = 80

LIVE_CHANCE[data_id]  = 20
AMMO_MAX[data_id] = 10

ATK_CODE[data_id] = "target.add_state(5);"

#===========战略用=============
EXP[data_id]  =      20                
PRICE[data_id]  =    795              
EXP_NEED[data_id]  = 5              
NEXT_LEVEL[data_id]  = [] 
CAPTAIN_SKILL[data_id]  = nil

end
