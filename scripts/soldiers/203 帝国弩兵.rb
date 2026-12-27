module Figter_data
  
data_id = 13
#=====基本、模型信息==========
CHARACTER_NAME[data_id] = "E_Crossbowman"
ATK_SE[data_id] = "spearbasic_0"
ATK_SE_NUM[data_id] = 9
DEF_SE[data_id] = nil
DEF_SE_NUM[data_id] = nil
S_ATK_SE[data_id] = "arrowbasic_"
S_ATK_SE_NUM[data_id] = 14
AMMO_NAME[data_id] = "Missile_CrossbowBolt"
AMMO_D_NAME[data_id] = "DROP_CrossbowBolt"
S_SHOOT_SE[data_id] = "cbow_0"
S_SHOOT_SE_NUM[data_id] = 5
S_PASSBY_SE[data_id] = "bolt_pass_0"
S_PASSBY_SE_NUM[data_id] = 8
S_DROP_SE[data_id] = "bolt_ground_0"
S_DROP_SE_NUM[data_id] = 8
S_FLY_TYPE[data_id] = 0
#=======类别=================
THE_NAME[data_id] = "帝国弩兵"
IS_CAL[data_id]  =   false
IS_ARC[data_id]  =   true
HEAVY[data_id]  =    false 
LABEL[data_id] = 5
DESCRIPTION[data_id] = "赫西帝国弩手，中装步兵，即使训练周期比弓箭手短，但是弩出色的穿透力使他们成为了帝国最优秀的射手。"
#==========属性==============
HP_MAX[data_id]  =   225
AMMOR_HP[data_id]  = 20
SHD_HP[data_id]  =   0
BASE_ATK[data_id]  = 75
BRO_ATK[data_id]  =  5
S_BASE_ATK[data_id] = 165
S_BRO_ATK[data_id]  = 80
ATK_SKILL[data_id] = 20
DEF_SKILL[data_id] = 5
ANTI_CAV[data_id]  = 0
ANTI_INF[data_id]  = 0
CHARGE_BOUN[data_id]=20
MORALE[data_id]  =   65    #100max
CRITICAL_HIT[data_id] = 0
EXPLOSION_SETTINGS[data_id] = nil

ATK_FR[data_id] = 165
ATK_RANGE[data_id]  =  1
ENGAGE_RANGE[data_id]  =  14
ENGAGE_RANGE_MIN[data_id]  =  4
MOVEMENT_SPEED[data_id]  =  2.5
ACCURATCY[data_id]  = 85

LIVE_CHANCE[data_id]  = 20
AMMO_MAX[data_id] = 18


ATK_CODE[data_id] = nil

#===========战略用=============
EXP[data_id]  =      6                
PRICE[data_id]  =    275              
EXP_NEED[data_id]  = 50              
NEXT_LEVEL[data_id]  = [] 
CAPTAIN_SKILL[data_id]  = 7



end
