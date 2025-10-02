LUAGUI_NAME = "Instant Puzzle Reward"
LUAGUI_AUTH = "KSX"
LUAGUI_DESC = "Instant Puzzle Reward"

epiccheck = 0x585B61
stmcheck = 0x585E59
stmjpcheck = 0x585E09

function _OnInit()
	if ENGINE_TYPE == "BACKEND" then
	IsEpicGame = 0
	IsSteamGame = 0
	IsSteamJPGame = 0
	end
end

function _OnFrame()	

			if ReadLong(epiccheck) == 0x7265737563697065 and IsEpicGame == 0 then
				IsEpicGame = 1
				ConsolePrint("Instant Puzzle Reward (EPIC GL) - installed")
			end
			
			if ReadLong(stmcheck) == 0x7265737563697065 and IsSteamGame == 0 then
				IsSteamGame = 1
				ConsolePrint("Instant Puzzle Reward (Steam GL) - installed")
			end
			
			if ReadLong(stmjpcheck) == 0x7265737563697065 and IsSteamJPGame == 0 then
				IsSteamJPGame = 1
				ConsolePrint("Instant Puzzle Reward (Steam JP) - installed")
			end
		
			if IsEpicGame == 1 then
					WriteByte(0x33E16F, 0xEB)
			end
			
			if IsSteamGame == 1 then
					WriteByte(0x33EDAF, 0xEB)
			end
	
			if IsSteamJPGame == 1 then
					WriteByte(0x33EB2F, 0xEB)
			end
end
