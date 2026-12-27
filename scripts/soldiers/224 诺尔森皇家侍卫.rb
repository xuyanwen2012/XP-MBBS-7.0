module Figter_data
  
data_id = 34
#=====基本、模型信息==========
CHARACTER_NAME[data_id]  =  "N_RoyalGuards"
ATK_SE[data_id]  = "axehit_"     #攻击音效 （击中）
ATK_SE_NUM[data_id]  = 1              #攻击音效数量
DEF_SE[data_id] = "metal_on_wood_0"
DEF_SE_NUM[data_id] = 9
S_ATK_SE[data_id]  = nil              #远程攻击音效 （击中）
S_ATK_SE_NUM[data_id]  = nil          #远程攻击音效数量
AMMO_NAME[data_id]  =    nil          #弹药模型名字
AMMO_D_NAME[data_id]  = nil           #落地后的弹药模型名字
S_SHOOT_SE[data_id] = nil             #射击音效
S_SHOOT_SE_NUM[data_id] = nil         #射击音效数量
S_PASSBY_SE[data_id] = nil
S_PASSBY_SE_NUM[data_id] = nil
S_DROP_SE[data_id] = nil
S_DROP_SE_NUM[data_id] = nil
S_FLY_TYPE[data_id] = nil
#=======类别=================
THE_NAME[data_id]  = "诺尔森皇家侍卫"
IS_CAL[data_id]  =   false
IS_ARC[data_id]  =   false
HEAVY[data_id]  =    true 
LABEL[data_id] = 2
DESCRIPTION[data_id] = "被奥丁选中之人，自幼饮血茹毛，在杀戮中成长。配有整片北地最优秀的盔甲，和令敌人闻风丧胆的巨型战斧。是国王拉格纳的最强近卫。"
#==========属性==============
HP_MAX[data_id]  =   605
AMMOR_HP[data_id]  = 75
SHD_HP[data_id]  =   0
BASE_ATK[data_id]  = 135
BRO_ATK[data_id]  =  30
S_BASE_ATK[data_id] = 0
S_BRO_ATK[data_id]  = 0
ATK_SKILL[data_id] = 65
DEF_SKILL[data_id] = 60
ANTI_CAV[data_id]  = 0
ANTI_INF[data_id]  = 20
CHARGE_BOUN[data_id]=100
MORALE[data_id]  =   100    #100max
CRITICAL_HIT[data_id] = 20
EXPLOSION_SETTINGS[data_id] = nil

ATK_FR[data_id] = 30
ATK_RANGE[data_id]  =  1
ENGAGE_RANGE[data_id]  =  1
ENGAGE_RANGE_MIN[data_id]  =  1
MOVEMENT_SPEED[data_id]  =  1.5
ACCURATCY[data_id]  = 100

LIVE_CHANCE[data_id]  = 35
AMMO_MAX[data_id] = 0

ATK_CODE[data_id] = "@target.add_state(4); @target.move_backward"

#===========战略用=============
EXP[data_id]  =      8                
PRICE[data_id]  =    275              
EXP_NEED[data_id]  = 35              
NEXT_LEVEL[data_id]  = []      
CAPTAIN_SKILL[data_id]  = 14


end
