module Figter_data
  
data_id = 24
#=====基本、模型信息==========
CHARACTER_NAME[data_id]  =  "HERO_Hero2"
ATK_SE[data_id]  = "swordbasic_"
ATK_SE_NUM[data_id]  = 11
DEF_SE[data_id] = nil
DEF_SE_NUM[data_id] = nil
S_ATK_SE[data_id]  = nil
S_ATK_SE_NUM[data_id]  = nil
AMMO_NAME[data_id]  =    nil
AMMO_D_NAME[data_id]  = nil
S_SHOOT_SE[data_id] = nil
S_SHOOT_SE_NUM[data_id] = nil
S_PASSBY_SE[data_id] = nil
S_PASSBY_SE_NUM[data_id] = nil
S_DROP_SE[data_id] = nil
S_DROP_SE_NUM[data_id] = nil
S_FLY_TYPE[data_id] = nil
#=======类别=================
THE_NAME[data_id]  = "路尼克"
IS_CAL[data_id]  =   false
IS_ARC[data_id]  =   false
HEAVY[data_id]  =    false 
LABEL[data_id] = 7
DESCRIPTION[data_id] = "出身贫穷，14岁即加入了帝国，由于屡立战功，被提拔为百户长"
#==========属性==============
HP_MAX[data_id]  =   550
AMMOR_HP[data_id]  = 40
SHD_HP[data_id]  =   30
BASE_ATK[data_id]  = 85
BRO_ATK[data_id]  =  5
S_BASE_ATK[data_id] = 0
S_BRO_ATK[data_id]  = 0
ATK_SKILL[data_id] = 45
DEF_SKILL[data_id] = 0
ANTI_CAV[data_id]  = 0
ANTI_INF[data_id]  = 0
CHARGE_BOUN[data_id]=20
MORALE[data_id]  =   50    #100max
CRITICAL_HIT[data_id] = 10
EXPLOSION_SETTINGS[data_id] = nil

ATK_FR[data_id] = 15
ATK_RANGE[data_id]  =  1
ENGAGE_RANGE[data_id]  =  1
ENGAGE_RANGE_MIN[data_id]  =  1
MOVEMENT_SPEED[data_id]  =  3
ACCURATCY[data_id]  = 100

LIVE_CHANCE[data_id]  = 100
AMMO_MAX[data_id] = 0


ATK_CODE[data_id] = nil

#==========英雄特性==============
#体力值
SP_MAX[data_id] = 300
#加速量
ACC_VALUE[data_id] = 1
#防御减少量
GUARD_VALUE[data_id] = 1
#加速消耗体力（每帧）
ACC_COST_SP[data_id] = 2
#跳越消耗体力
JUMP_COST_SP[data_id] = 35
#大跳越消耗体力
BIG_JUMP_COST_SP[data_id] = 30
#恢复体力没帧（每帧）
SP_REGAINED[data_id] = 4
#攻击体力消耗
ATK_COST_SP[data_id] = 50

HERO_ATK_SE[data_id] = "V_Attack"
HERO_ATK_SE_NUM[data_id] = 5
#英雄死亡呻吟
HERO_DEAD_SE[data_id] = "V_Defeat"
HERO_DEAD_SE_NUM[data_id] = 1
HERO_GET_HIT_SE[data_id] = "V_Damage"
HERO_GET_HIT_SE_NUM[data_id] = 3
#===========战略用=============
EXP[data_id]  =      50               
PRICE[data_id]  =    999              
EXP_NEED[data_id]  = 999           
NEXT_LEVEL[data_id]  = []
CAPTAIN_SKILL[data_id]  = nil




end
