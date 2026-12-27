module Figter_data
  
data_id = 16
#=====基本、模型信息==========
CHARACTER_NAME[data_id] = "O_Greenwood"
ATK_SE[data_id] = "swordbasic_"
ATK_SE_NUM[data_id] = 11
DEF_SE[data_id] = nil
DEF_SE_NUM[data_id] = nil
S_ATK_SE[data_id] = "arrowbasic_"
S_ATK_SE_NUM[data_id] = 14
AMMO_NAME[data_id] = "Missile_LongArrow"
AMMO_D_NAME[data_id] = "DROP_LongArrow"
S_SHOOT_SE[data_id] = "bow_shoot_0"
S_SHOOT_SE_NUM[data_id] = 5
S_PASSBY_SE[data_id] = "arrow_pass_0"
S_PASSBY_SE_NUM[data_id] = 9
S_DROP_SE[data_id] = "arrow_ground_0"
S_DROP_SE_NUM[data_id] = 8
S_FLY_TYPE[data_id] = 0
#=======类别=================
THE_NAME[data_id] = "绿林游侠"
IS_CAL[data_id]  =   false
IS_ARC[data_id]  =   true
HEAVY[data_id]  =    false 
LABEL[data_id] = 5
DESCRIPTION[data_id] = "不法之徒，轻步兵，时常穿梭于森林之中，他们是冷血的猎人，专门捕猎平民百姓"
#==========属性==============
HP_MAX[data_id]  =   155
AMMOR_HP[data_id]  = 20
SHD_HP[data_id]  =   0
BASE_ATK[data_id]  = 65
BRO_ATK[data_id]  =  5
S_BASE_ATK[data_id] = 135
S_BRO_ATK[data_id]  = 5
ATK_SKILL[data_id] = 20
DEF_SKILL[data_id] = 5
ANTI_CAV[data_id]  = 0
ANTI_INF[data_id]  = 0
CHARGE_BOUN[data_id]=0
MORALE[data_id]  =   60    #100max
CRITICAL_HIT[data_id] = 0
EXPLOSION_SETTINGS[data_id] = nil

ATK_FR[data_id] = 85
ATK_RANGE[data_id]  =  1
ENGAGE_RANGE[data_id]  =  16
ENGAGE_RANGE_MIN[data_id]  =  3
MOVEMENT_SPEED[data_id]  =  3
ACCURATCY[data_id]  = 75

LIVE_CHANCE[data_id]  = 20
AMMO_MAX[data_id] = 27

ATK_CODE[data_id] = nil

#===========战略用=============
EXP[data_id]  =      3                
PRICE[data_id]  =    185              
EXP_NEED[data_id]  = 50              
NEXT_LEVEL[data_id]  = [] 
CAPTAIN_SKILL[data_id]  = nil



end
