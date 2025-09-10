input();






if(state == State.menu){
	
	mouseOverMenu = "";
	if(selectingEnemy){
		
		var oldCur = cursor;
		var moveCur = 0;
		if(yIn < 0){ moveCur -= 1; }
		if(yIn > 0){ moveCur += 1; }
		if(xIn < 0){ moveCur -= 5; }
		if(xIn > 0){ moveCur += 5; }
		
		if(moveCur != 0){
			do {
				cursor += moveCur;
				if(cursor == 19){ cursor = 0; }
				if(cursor == -5){ cursor = 14; }
				if(cursor > 14 && abs(moveCur) <= 1){ cursor = 0; }
				if(cursor > 14 && abs(moveCur) > 1){ cursor -= 14; }
				if(cursor < 0 && abs(moveCur) <= 1){ cursor = 14; }
				if(cursor < 0 && abs(moveCur) > 1){ cursor += 14; }
				
				var canSelect = cursor < 5 || !selectingEnemyFrontOnly;
			
			} until(mobs[cursor] != noone && canSelect);
		}
		
		if(mouseInPrio){
			for(var i=0; i<array_length(mobs); i++){
				if(mobs[i] == noone){ continue; }
				var a = 700;
				var b = 64 + (i * 130);
				while(b > 584){
					a += 80;
					b -= 650;
				}
				
				if(mouse_x >= a && mouse_x < a + 64){
					if(mouse_y >= b && mouse_y < b + 64){
						var canSelect = cursor < 5 || !selectingEnemyFrontOnly;
						if(canSelect){
							mouseOverMenu = mobs[i];
							cursor = i;
							break;
						}
					}
				}
			}
		}
		
		if(pressedNO){
			menuCreate(Menu.battle);
			return;
		}
		
		if(pressedOK || (clicked && mouseOverMenu != "")){
			actionTarget = mobs[cursor];
			battleActionQueue();
			return;
		}
		
		
	} else {
		if(yIn != 0){
			cursor += yIn;
			if(cursor >= array_length(menu)){ cursor = 0; }
			if(cursor < 0){ cursor = array_length(menu) - 1; }
		}
	
		if(mouseInPrio){
			if(mouse_x >= xMenu && mouse_x < xMenu + menuW + 10){
				for(var i=0; i<array_length(menu); i++){
					var b1 = yMenu + 10 + ( (menuH + 10) * i);
					var b2 = b1 + menuH;
			
					if(mouse_y >= b1 && mouse_y < b2){
						mouseOverMenu = menu[i];
						cursor = i;
						break;
					}
				}
			}
		}
		//show_debug_message(mouseOverMenu);
	}
	
	
	
	if(pressedOK || (clicked && mouseOverMenu != "")){
		action = menu[cursor];
		
		if(menuName == Menu.title){
			if(cursor == 0){ 
				menuCreate(Menu.ship); }
			else if(cursor == 1){ menuCreate(Menu.erase); }
		}
		
		else if(menuName == Menu.erase){
			if(cursor == 0){ menuCreate(Menu.title); }
			else if(cursor == 1){ menuCreate(Menu.title); }
		}
		
		else if(menuName == Menu.ship){
			
			lastShipCur = cursor; 
			if(action == "Bridge"){ menuCreate(Menu.choosePlanet); }
			
			
		}
		
		else if(menuName == Menu.choosePlanet){
			if(cursor == 0){ 
				world = 0; zone = 0;
				party = [noone, noone, noone, noone, noone, noone];
				menuCreate(Menu.makeParty); 
			}
		}
		
		else if(menuName == Menu.makeParty){
			if(partyCreateSlot == 0 && action == "Use last team"){
				party = lastParty; partyCreateSlot = 6;
				menuCreate(Menu.makeParty);
			}
			else if (partyCreateSlot < 6){
				if(action == "This is enough people"){
					partyCreateSlot = 6;
				} else {
					party[partyCreateSlot] = menuNote[cursor];
					partyCreateSlot ++;
				}
				menuCreate(Menu.makeParty);
			} else {
				if(action == "No" || action == "OK"){ 
					partyCreateSlot --;
					party[partyCreateSlot] = noone;
					
					while(partyCreateSlot > 0 && party[partyCreateSlot - 1] == noone){ partyCreateSlot --; }
					
					menuCreate(Menu.makeParty);
				}
				if(action == "Yes"){
					for(var i=0; i<6; i++){ 
						if(party[i] == noone){ continue; }
						party[i].slot = i; 
					}
					worldGen();
					menuCreate(Menu.explore);
				}
			}
			
		} else if(menuName == Menu.explore){
			
			if(zoneProgress <= 0 && cursor == 0){
				if(zone > 0){
					zoneProgress = 100;
					zone --;
					worldGen();
					menuCreate(Menu.explore);
				} else {
					menuCreate(Menu.ship);
				}
			}
			else if(zoneProgress >= 100 && cursor == 0){
				zone ++;
				zoneProgress = 0;
				worldGen();
				if(!inWorld){
					menuCreate(Menu.ship);
				} else {
					menuCreate(Menu.explore);
				}
			}
			
			if(action == "Go Forward"){
				var zp = zoneProgress + irandom_range(progMin, progMax);
				zoneProgress = clamp(zp, 0, 100);
				state = State.explore;
			}
			
			if(action == "Backtrack"){
				var zp = zoneProgress - irandom_range(progMin, progMax);
				zoneProgress = clamp(zp, 0, 100);
				state = State.explore;
			}
			
			
		} else if (menuName == Menu.battle){
			
			if(action == "Shoot"){
				actionWord = action;
				menuCreate(Menu.selectAnyMob);
			}
			if(action == "Strike"){
				actionWord = action;
				menuCreate(Menu.selectFrontMob);
			}
			
		}
		
	} else if (pressedNO){
		if(menuName == Menu.choosePlanet){ menuCreate(Menu.ship); }
		if(menuName == Menu.makeParty){
			if(partyCreateSlot == 0){
				menuCreate(Menu.choosePlanet);
			} else {
				partyCreateSlot --;
				party[partyCreateSlot] = noone;
				menuCreate(Menu.makeParty);
			}
		}
	}
	
	
	return;
}





if(state == State.explore){ exploreRoll(); }
if(state == State.ani){ combat(); }