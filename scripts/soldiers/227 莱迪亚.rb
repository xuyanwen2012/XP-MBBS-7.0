module Figter_data
  
data_id = 37
#=====基本、模型信息==========
CHARACTER_NAME[data_id]  =  "HERO_Hero4"
ATK_SE[data_id] = "spearbasic_0"
ATK_SE_NUM[data_id] = 9
DEF_SE[data_id] = nil
DEF_SE_NUM[data_id] = nil
S_ATK_SE[data_id] = "arrowbasic_"
S_ATK_SE_NUM[data_id] = 14
AMMO_NAME[data_id] = "Missile_RedArrow"
AMMO_D_NAME[data_id] = "DROP_LongArrow"
S_SHOOT_SE[data_id] = "bow twang_0"
S_SHOOT_SE_NUM[data_id] = 2
S_PASSBY_SE[data_id] = "arrow_pass_0"
S_PASSBY_SE_NUM[data_id] = 9
S_DROP_SE[data_id] = "arrow_ground_0"
S_DROP_SE_NUM[data_id] = 8
S_FLY_TYPE[data_id] = 0
#=======类别=================
THE_NAME[data_id]  = "莱迪亚"
IS_CAL[data_id]  =   false
IS_ARC[data_id]  =   true
HEAVY[data_id]  =    false 
LABEL[data_id] = 7
DESCRIPTION[data_id] = "又可爱又萌萌哒地小天使酱~ "
#==========属性==============
HP_MAX[data_id]  =   550
AMMOR_HP[data_id]  = 40
SHD_HP[data_id]  =   30
BASE_ATK[data_id]  = 85
BRO_ATK[data_id]  =  5
S_BASE_ATK[data_id] = 150
S_BRO_ATK[data_id]  = 5
ATK_SKILL[data_id] = 20
DEF_SKILL[data_id] = 5
ANTI_CAV[data_id]  = 0
ANTI_INF[data_id]  = 0
CHARGE_BOUN[data_id]=0
MORALE[data_id]  =   50    #100max
CRITICAL_HIT[data_id] = 0
EXPLOSION_SETTINGS[data_id] = nil

ATK_FR[data_id] = 30
ATK_RANGE[data_id]  =  1
ENGAGE_RANGE[data_id]  =  9
ENGAGE_RANGE_MIN[data_id]  =  1
MOVEMENT_SPEED[data_id]  =  3
ACCURATCY[data_id]  = 70

LIVE_CHANCE[data_id]  = 100
AMMO_MAX[data_id] = 50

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

HERO_ATK_SE[data_id] = "A_ATTACK0"
HERO_ATK_SE_NUM[data_id] = 1
#英雄死亡呻吟
HERO_DEAD_SE[data_id] = "A_DAMAGE0"
HERO_DEAD_SE_NUM[data_id] = 3
HERO_GET_HIT_SE[data_id] = "A_DAMAGE0"
HERO_GET_HIT_SE_NUM[data_id] = 3
#===========战略用=============
EXP[data_id]  =      50               
PRICE[data_id]  =    999              
EXP_NEED[data_id]  = 999           
NEXT_LEVEL[data_id]  = []
CAPTAIN_SKILL[data_id]  = nil



end
