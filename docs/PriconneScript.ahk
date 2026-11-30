#HotIf WinActive("ahk_exe PrincessConnectReDive.exe")
imgDir := A_ScriptDir "\docs\Images"
refShopX := 0
refShopY := 0
F1:: {
    global refShopX
    global refShopY
    if ImageSearch(&ShopX, &ShopY, 0, 0, A_ScreenWidth, A_ScreenHeight , "*30 " imgDir "\shop.png") {
	MouseMove ShopX - 450, ShopY + 200
	refShopX := ShopX
	refShopY := ShopY
	Click
    }
    Sleep 2500
    if AskStaminaCollection() {
	StaminaCollection()
	MouseMove ShopX - 450, ShopY + 200
	Click
    }
    if AskStaminaUse() {
	StaminaUse()
    }
    MouseClick "Left", ShopX - 75, ShopY - 750
    Sleep 2000
    ExtraQuest()
    ArenaChallenges()
    Sleep 1000    
    MouseClick "Left", ShopX - 1500, ShopY + 200
    Sleep 2000
    MouseClick "Left", ShopX + 450, ShopY
    Sleep 2000
    Click
    Sleep 2000
    if ImageSearch(&closeX, &closeY, 0, 0, A_ScreenWidth, A_ScreenHeight , "*30 " imgDir "\close.png") {
	MouseClick "Left", closeX, closeY
	Sleep 1000
    } 
    Sleep 2000
    if ImageSearch(&backArrowX, &backArrowY, 0, 0, A_ScreenWidth, A_ScreenHeight , "*30 " imgDir "\backArrow.png") {
	MouseClick "Left", backArrowX, backArrowY
	Sleep 2000
    }
    Sleep 2000
    if askItemPurchase() {
	itemPurchase()
    }
    MsgBox "Script has ended"
}
 
;ask if to collect stamina
AskStaminaCollection() {
    if MsgBox("Collect Stamina?", "Confirm", "YesNo") = "Yes" {
	return true
    }
    return false
}
 
;collect stamina
StaminaCollection() {
    global refShopX
    global refShopY
 
    MouseMove refShopX - 150, refShopY + 200
    Click
    Sleep 10000
    if ImageSearch(&closeX, &closeY, 0, 0, A_ScreenWidth, A_ScreenHeight , "*30 " imgDir "\close.png") {
	MouseClick "Left", closeX, closeY
	Sleep 1000
	MouseClick "Left", refShopX + 600, refShopY - 50
	Sleep 1000
	MouseClick "Left", 1271, 1293
	Sleep 1000
	MouseClick "Left", refShopX - 450, refShopY + 200
	Sleep 1000
    }
}
 
;ask if to use stamina
AskStaminaUse() {
    if MsgBox("Use Stamina for daily challenges?", "Confirm", "YesNo") = "Yes" {
	return true
    }
    return false
 
}
 
;using stamina
StaminaUse(){
     MouseClick "Left", 646, 814
     Sleep 3000
     if ImageSearch(&SkipX, &SkipY, 0, 0, A_ScreenWidth, A_ScreenHeight , "*30 " imgDir "\Skip.png") {
	MouseMove SkipX, SkipY
	Click
	Sleep 1000
	askPreset()
	Sleep 1000
	MouseClick "Left", 2149, 1330
	Sleep 1000
	MouseClick "Left", 1626, 1325
	Sleep 2000
	MouseClick "Left", 1338, 1339
	Sleep 3000
	MouseClick "Left", 1338, 1339
	Sleep 2000
	if ImageSearch(&okX, &okY, 0, 0, A_ScreenWidth, A_ScreenHeight , "*30 " imgDir "\ok.png") {
	    MouseClick "Left", okX, okY
	    Sleep 2000
	}
	SecretShop()
	MouseClick "Left", 1338, 1339
	Sleep 1000	
    }
    if ImageSearch(&backArrowX, &backArrowY, 0, 0, A_ScreenWidth, A_ScreenHeight , "*30 " imgDir "\backArrow.png") {
	MouseClick "Left", backArrowX, backArrowY
	Sleep 2000
    }
}

;ask which preset to use
askPreset() {
    Loop {
	presetNum := InputBox("Which preset do you wish to run, from 1 to 7?", "Setup", , "1")
	if presetNum.Result != "OK"{
	    return
	}
	if IsInteger(presetNum.Value) && (presetNum.Value >= 1 && presetNum.Value <= 7) {
	    break
	} else {
	    MsgBox "Please enter a whole number from 1 to 7"
	}
    }
    Sleep 1000
    if ImageSearch(&presetX, &presetY, 0, 0, A_ScreenWidth, A_ScreenHeight , "*30 " imgDir "\Preset.png") {
	MouseClick "Left", presetX + ((presetNum.Value - 1) * 300) + 15, presetY
    } 
}
 
;secret shop code
SecretShop() {
    if ImageSearch(&SecretShopX, &SecretShopY, 0, 0, A_ScreenWidth, A_ScreenHeight , "*30 " imgDir "\secretShop.png") {
	MouseMove SecretShopX + 50, SecretShopY + 100
	Click
	Sleep 1000
	MouseMove SecretShopX + 50, 1250
	Sleep 1000
	Click
	Sleep 1000
	MouseMove 1649, 1300
	Click
	Sleep 1000
	MouseClick "Left", 1261, 1337
	Sleep 1000
 
    }
}
 
;Extra Quests for the rest of dailies
ExtraQuest() {
    global refShopX
    global refShopY
    MouseClick "Left", refShopX - 75, refShopY - 150
    Sleep 2000
    if ImageSearch(&ExtremeX, &ExtremeY, 0, 0, A_ScreenWidth, A_ScreenHeight , "*30 " imgDir "\ExtremeV.png") {
		MouseClick "Left", ExtremeX, ExtremeY
		Sleep 1000
		MouseClick "Left", refShopX - 500, refShopY
		Sleep 1000
		MouseClick "Left", 1275, 1343
		Sleep 2000
		MouseClick "Left", 1275, 1343
		Sleep 5000
		MouseClick "Left", refShopX - 75, refShopY - 750
		Sleep 1000
		Loop 2 {
	    	Click
	    	Sleep 1000
	    	if ImageSearch(&MinusX, &MinusY, 0, 0, A_ScreenWidth, A_ScreenHeight , "*30 " imgDir "\minus.png") {
				MouseClick "Left", MinusX + 150, MinusY - 10
				Sleep 1000
				if ImageSearch(&okBlueX, &okBlueY, 0, 0, A_ScreenWidth, A_ScreenHeight , "*30 " imgDir "\okBlue.png") {
		    		MouseClick "Left", okBlueX, okBlueY
		    		Sleep 1000
		    		MouseClick "Left", 1338, 1339
		    		Sleep 3000
		    		MouseClick "Left", 1338, 1339
		    		Sleep 2000
		    		if A_index = 1 {
						MouseMove refShopX - 75, refShopY - 750
		        		Sleep 2000
		    		}
				}
	     	}
		}
    }
    Sleep 2000
}
 
;challenges in arena
ArenaChallenges() {
    global refShopX
    global refShopY
    Loop 2 {
		if A_index = 1 {
	    	MouseMove refShopX, refShopY
		} else {
	    	MouseMove refShopX + 350, refShopY
		}
	Click
    Sleep 2000
    Click
    Sleep 2000
    if A_index = 2 {
		Loop 3 {
			MouseClick "Left", refShopX + 350, refShopY
    		Sleep 5000
		}
	} else {
	    MouseClick "Left", refShopX + 350, refShopY
    	Sleep 8000
 
	}
    MouseClick "Left", 2446, 1013
    Sleep 10000
    MouseClick "Left", 2174, 1406
    Sleep 3000
	if ImageSearch(&okX, &okY, 0, 0, A_ScreenWidth, A_ScreenHeight , "*30 " imgDir "\ok.png") {
	    MouseClick "Left", okX, okY
	    Sleep 2000
	}
	if ImageSearch(&backArrowX, &backArrowY, 0, 0, A_ScreenWidth, A_ScreenHeight , "*30 " imgDir "\backArrow.png") {
	    MouseClick "Left", backArrowX, backArrowY
	    Sleep 2000
	}
	}
    Sleep 1000
}
 
;ask to purchase item from the dungeon store
askItemPurchase() {
    if MsgBox("Buy item at the dungeon store?", "Confirm", "YesNo") = "Yes" {
		return true
    }
    return false
}
 
;purchases an item from the dungeon store
itemPurchase() {
    global refShopX
    global refShopY
    storeInput := InputBox("Which character Shard do you want to buy", "Setup", , "Yukari")
    Sleep 1000
    MouseClick "Left", refShopX, refShopY
    Sleep 2000
    if ImageSearch(&dungeonCoinX, &dungeonCoinY, 0, 0, A_ScreenWidth, A_ScreenHeight , "*30 " imgDir "\dungeonCoin.png") {
		MouseClick "Left", dungeonCoinX, dungeonCoinY
		Sleep 1000
	if ImageSearch(&resetGrayX, &resetGrayY, 0, 0, A_ScreenWidth, A_ScreenHeight , "*30 " imgDir "\resetGray.png") {
	    MouseClick "Left", resetGrayX - 150, resetGrayY
	    Sleep 1000
	    Send storeInput.Value
	    Sleep 1000
	    MouseClick "Left", resetGrayX - 500, resetGrayY - 625
	    Sleep 1000
	    MouseClick "Left", resetGrayX + 600, resetGrayY
	    Sleep 1000
	    if ImageSearch(&okBlueX, &okBlueY, 0, 0, A_ScreenWidth, A_ScreenHeight , "*30 " imgDir "\okBlue.png") {
		    MouseClick "Left", okBlueX, okBlueY
		    Sleep 1000
		    MouseClick "Left", 1338, 1339
		    Sleep 3000
	   }
        }
    }
}
 
#HotIf
 
Esc::ExitApp
