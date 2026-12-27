
class Scene_Map   
  
  def confirm(freeze = false)
    # 演奏确定 SE
      $game_system.se_play($data_system.decision_se)
      cmd = Window_Command.new(160,["确定","取消"])
      cmd.x = 320-cmd.width/2
      cmd.y = 240-cmd.height/2
      cmd.z = 1001
      cmd.opacity = Wzj::OPACITY_IN_SLG 
      loop do
        $game_map.update unless freeze
        @spriteset.update unless freeze
        Graphics.update
        Input.update
        cmd.update
        if Input.trigger?(Input::B)
          # 演奏取消 SE
          $game_system.se_play($data_system.cancel_se)
          cmd.dispose
          break
        end
        if Input.trigger?(Input::C)
          # 演奏确定 SE
          $game_system.se_play($data_system.decision_se)
          case cmd.index
          when 0
            cmd.dispose
            return true
            #command_charge
            break
          when 1
            cmd.dispose
            return false
            #command_follow
            break      
          end
        end
      end

   end   
end      
