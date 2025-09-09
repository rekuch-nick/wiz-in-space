function menuCreateAt(options, a, b){
	ww.xMenu = a;
	ww.yMenu = b;
	ww.state = State.menu;
	ww.menu = options;
	ww.menuW = 260;
	ww.menuH = 20;
}

function menuCreateWideAt(options, a, b){
	ww.xMenu = a;
	ww.yMenu = b;
	ww.state = State.menu;
	ww.menu = options;
	ww.menuW = 360;
	ww.menuH = 20;
}

function menuCreateBigAt(options, a, b){
	ww.xMenu = a;
	ww.yMenu = b;
	ww.state = State.menu;
	ww.menu = options;
	ww.menuW = 560;
	ww.menuH = 40;
}



function menuCreate(mm){
	ww.menuName = mm;
	ww.menuTitle = "";
	ww.useMenuNotes = false;
	ww.menuNoteNote = "";
	ww.drawParty = false;
	ww.state = State.menu;
	ww.selectingEnemy = false;
	
	if(mm == Menu.title){
		ww.cursor = 0;
		menuCreateAt(["Start", "Erase Data"],
			350, 100);
	} else if(mm == Menu.erase){
		ww.cursor = 0;
		ww.menuTitle = "Are you sure you want to delete all progress?";
		menuCreateAt(["Just Kidding", "Nevermind"],
			350, 100);
	} else if(mm == Menu.ship){
		ww.inWorld = false;
		ww.drawParty = false; ww.partyCreateSlot = 0;
		ww.party = [noone, noone, noone, noone, noone, noone, noone];
		ww.bg.sprite_index = imgScreenShip;
		ww.cursor = ww.lastShipCur;
		menuCreateAt(["Bridge", "Academy", "Quartermaster", "Barracks"],
			350, 100);
	} else if(mm == Menu.choosePlanet){
		ww.bg.sprite_index = imgScreenBGBridge;
		ww.menuTitle = "Where should we land?";
		ww.cursor = 0;
		menuCreateWideAt(["The dark surface of Kelfen"], 300, 100);
	
	
	} else if(mm == Menu.makeParty){
		ww.drawParty = true;
		ww.menuTitle = ww.partyCreateSlot < 3 ? "Choose vanguard" : "Choose support";
		var ops = [];
		if(ww.partyCreateSlot == 6){
			if(arrayContains(ww.party, ww.char[0])){
				ww.menuTitle = "Embark with this team?";
				menuCreateAt(["Yes", "No"], 350, 100);
			} else {
				ww.menuTitle = "We can't risk exploring without you!";
				menuCreateAt(["OK"], 350, 100);
			}
			if(ww.cursor >= array_length(ww.menu)){ ww.cursor = 0; }
			return;
		}
		
		ww.menuNoteNote = "Party Select";
		ww.useMenuNotes = true;
		ww.menuNote = [];
		for(var i=0; i<array_length(ww.char); i++){
			if(!arrayContains(ww.party, ww.char[i])){
				ops[array_length(ops)] = ww.char[i].nam;
				ww.menuNote[array_length(ww.menuNote)] = ww.char[i];
			}
		}
		if(ww.partyCreateSlot == 0){ ops[array_length(ops)] = "Use last team"; }
		if(arrayContains(ww.party, ww.char[0])){ ops[array_length(ops)] = "This is enough people"; }
		
		menuCreateBigAt(ops, 200, 50);
		if(ww.cursor >= array_length(ww.menu)){ ww.cursor = 0; }
	
	
	
	
	
	} else if(mm == Menu.explore){
		
		ww.menuTitle = ww.exploreMessage;
		var ops = [];
		
		if(ww.zoneProgress < 1){
			ops[array_length(ops)] = ww.exitTitle;
		}
		if(ww.zoneProgress >= 100){
			ops[array_length(ops)] = ww.nextTitle;
			ww.menuTitle = ww.atEndMessage;
		}
		
		if(ww.zoneProgress < 100){ ops[array_length(ops)] = "Go Forward"; }
		if(ww.zoneProgress > 0){ ops[array_length(ops)] = "Backtrack"; }
		
		menuCreateAt(ops, 350, 100);
	
	
	
	} else if(mm == Menu.battle){
		
		//handle battleInputChar >= 6, and is null??
		
		var char = ww.party[ww.battleInputChar];
		ww.menuTitle = "What will " + string(char.nam) + " do?";
		var ops = [];
		
		if(char.slot < 3){
			ops[array_length(ops)] = "Strike";
		}
		ops[array_length(ops)] = "Shoot";
		ops[array_length(ops)] = "Guard";
		ops[array_length(ops)] = "Tech";
		ops[array_length(ops)] = "Item";
		ops[array_length(ops)] = "Run";
		
		menuCreateAt(ops, 350, 100);
		cursor = char.lastBattleCur;
	
	} else if(mm == Menu.selectAnyMob){
		menuTitle = "Pick a monster to " + actionWord;
		menuCreateAt([], 350, 100);
		cursor = 0;
		selectingEnemy = true;
		selectingEnemyFrontOnly = false;
	} else if(mm == Menu.selectFrontMob){
		menuTitle = "Pick a monster to " + actionWord;
		menuCreateAt([], 350, 100);
		cursor = 0;
		selectingEnemy = true;
		selectingEnemyFrontOnly = true;
		
	
	} else {
		show_debug_message("menu create fail case")
	}
}