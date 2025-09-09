function battleSetup(){
	
	actionList = [];
	battleInputChar = 0;
	while(!charCanAct(party[battleInputChar])){
		battleInputChar ++;
	}
	inBattle = true;
	menuCreate(Menu.battle);
}

function battleOrder(){
	
	actors = [];
	
	for(var i=0; i<6; i++){
		var c = ww.party[i];
		if(!charCanAct(c)){ continue; }
		c.slot = i;
		c.iniRoll = irandom_range(1, 10) + irandom_range(1, 10) + clamp(c.dex - 10, 0, c.dex);
		
		actors[array_length(actors)] = c;
	}
	
	for(var i=0; i<array_length(mobs); i++){
		var c = ww.mobs[i];
		if(!charCanAct(c)){ continue; }
		c.slot = i;
		c.iniRoll = irandom_range(1, 10) + irandom_range(1, 10) + c.ini;
		
		actors[array_length(actors)] = c;
	}
	
	
	
	array_sort(actors, compare_initiative);

}

function compare_initiative(a, b) {
    if (a.iniRoll > b.iniRoll) return -1; // a goes before b for descending order
    if (a.iniRoll < b.iniRoll) return 1;  // b goes before a
    return 0; // Equal, order doesn't matter
}




function battleActionQueue(){
	var act = {
		actor: party[battleInputChar],
		action: actionWord,
		tech: actionTech,
		target: actionTarget,
		item: actionItem
	}
	
	actionList[array_length(actionList)] = act;
	
	battleInputChar ++;
	while(battleInputChar < 6 && !charCanAct(party[battleInputChar])){
		battleInputChar ++;
	}
	
	if(battleInputChar < 6){
		menuCreate(Menu.battle);
	} else {
		state = State.ani;
		battleOrder();
		battlerIndex = 0;
		return;
	}
	
}

function charCanAct(c){
	if(c == noone){ return false; }
	//stun checkes, etc
	return c.hp >= 1;
}

function charCanBeTargeted(c){
	if(c == noone){ return false; }
	return c.hp >= 1;
}











