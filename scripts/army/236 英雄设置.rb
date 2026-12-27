class Game_Actor < Game_Battler
  
  # 初始军队格式：
  # (角色在数据库的ID) => （预设军队ID）
  ACTORS_HAS_INI_ARMY = {
  6 => 1 ,
  7 => 2 ,
  8 => 3 ,
  9 => 4
  }
  # 英雄格式：
  # (角色在数据库的ID) => （士兵ID中的自己）
  ACTORS_ID = {
  6 => 20,
  7 => 24,
  8 => 25,
  9 => 37
  
  }
  
  
end  
