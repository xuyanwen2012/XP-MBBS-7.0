module Figter_data
  
data_id = 25
#=====基本、模型信息==========
CHARACTER_NAME[data_id]  =  "E_Knight"
ATK_SE[data_id]  = "spearbasic_0"
ATK_SE_NUM[data_id]  = 9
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
THE_NAME[data_id]  = "贵族骑士"
IS_CAL[data_id]  =   true
IS_ARC[data_id]  =   false
HEAVY[data_id]  =    true 
LABEL[data_id] = 7
DESCRIPTION[data_id] = "贵族出身，训练有素贵族。每一个贵族身后都是一群仆人扈从与奴隶。"
#==========属性==============
HP_MAX[data_id]  =   675
AMMOR_HP[data_id]  = 40
SHD_HP[data_id]  =   60
BASE_ATK[data_id]  = 100
BRO_ATK[data_id]  =  15
S_BASE_ATK[data_id] = 0
S_BRO_ATK[data_id]  = 0
ATK_SKILL[data_id] = 55
DEF_SKILL[data_id] = 45
ANTI_CAV[data_id]  = 15
ANTI_INF[data_id]  = 15
CHARGE_BOUN[data_id]=180
MORALE[data_id]  =   90    #100max
CRITICAL_HIT[data_id] = 15
EXPLOSION_SETTINGS[data_id] = nil

ATK_FR[data_id] = 30
ATK_RANGE[data_id]  =  1
ENGAGE_RANGE[data_id]  =  1
ENGAGE_RANGE_MIN[data_id]  =  1
MOVEMENT_SPEED[data_id]  =  3.5
ACCURATCY[data_id]  = 100

LIVE_CHANCE[data_id]  = 100
AMMO_MAX[data_id] = 0


ATK_CODE[data_id] = nil

#==========英雄特性==============
#体力值
SP_MAX[data_id] = 250
#加速量
ACC_VALUE[data_id] = 1
#防御减少量
GUARD_VALUE[data_id] = 1
#加速消耗体力（每帧）
ACC_COST_SP[data_id] = 8
#跳越消耗体力
JUMP_COST_SP[data_id] = 999999
#大跳越消耗体力
BIG_JUMP_COST_SP[data_id] = 9999999
#恢复体力没帧（每帧）
SP_REGAINED[data_id] = 4
#攻击体力消耗
ATK_COST_SP[data_id] = 75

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
