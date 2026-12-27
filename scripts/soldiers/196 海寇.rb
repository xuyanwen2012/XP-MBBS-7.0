module Figter_data
  
data_id = 6
#=====基本、模型信息==========
CHARACTER_NAME[data_id] = "O_Viking"
ATK_SE[data_id] = "axehit_"
ATK_SE_NUM[data_id] = 1
DEF_SE[data_id] = "metal_on_wood_0"
DEF_SE_NUM[data_id] = 9
S_ATK_SE[data_id] = nil
S_ATK_SE_NUM[data_id] = nil
AMMO_NAME[data_id] = nil
AMMO_D_NAME[data_id] = nil
S_SHOOT_SE[data_id] = nil
S_SHOOT_SE_NUM[data_id] = nil
S_PASSBY_SE[data_id] = nil
S_PASSBY_SE_NUM[data_id] = nil
S_DROP_SE[data_id] = nil
S_DROP_SE_NUM[data_id] = nil
S_FLY_TYPE[data_id] = nil
#=======类别=================
THE_NAME[data_id] = "海寇"
IS_CAL[data_id]  =   false
IS_ARC[data_id]  =   false
HEAVY[data_id]  =    false 
LABEL[data_id] = 1
DESCRIPTION[data_id] = "北地掠夺者，中装步兵，没人知道他们从哪里来，但是所有人都知道他们战斧恐怖的威力"
#==========属性==============
HP_MAX[data_id]  =   425
AMMOR_HP[data_id]  = 35
SHD_HP[data_id]  =   0
BASE_ATK[data_id]  = 75
BRO_ATK[data_id]  =  25
S_BASE_ATK[data_id] = 0
S_BRO_ATK[data_id]  = 0
ATK_SKILL[data_id] = 50
DEF_SKILL[data_id] = 25
ANTI_CAV[data_id]  = 0
ANTI_INF[data_id]  = 25
CHARGE_BOUN[data_id]=40
MORALE[data_id]  =   60    #100max
CRITICAL_HIT[data_id] = 15
EXPLOSION_SETTINGS[data_id] = nil

ATK_FR[data_id] = 30
ATK_RANGE[data_id]  =  1
ENGAGE_RANGE[data_id]  =  1
ENGAGE_RANGE_MIN[data_id]  =  1
MOVEMENT_SPEED[data_id]  =  3
ACCURATCY[data_id]  = 100

LIVE_CHANCE[data_id]  = 20
AMMO_MAX[data_id] = 0

ATK_CODE[data_id] = nil

#===========战略用=============
EXP[data_id]  =      4                
PRICE[data_id]  =    150              
EXP_NEED[data_id]  = 25               
NEXT_LEVEL[data_id]  = [18]            
CAPTAIN_SKILL[data_id]  = 15

end
