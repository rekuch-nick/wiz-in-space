function combat(){
	
	
	selectingEnemy = false;
	aniCD --;
	if(aniCD > 0){ return; }
	drawForwardChar = noone;
	
	
	for(var i=0; i<array_length(mobs); i++){
		var c = mobs[i];
		if(c != noone && c.hp < 1 && !c.defeatedShown){
			addMessageCol(c.nam + " is defeated", c_lime);
			c.defeatedShown = true;
		}
	}
	
	
	//get current actor
	var c = actors[battlerIndex];
	
	
	if(charCanAct(c)){ 
	
	
	
		if(c.isPlayerChar){
			aniCD = 30; drawForwardChar = c;
			
			var act = actionList[actors[battlerIndex].slot]
			//execute action
			
			if(act.action == "Strike"){
				
				if(act.target == noone || act.target.hp < 1){
					act.target = newMobTarget(true);
				}
				if(act.target != noone){
					var dam = irandom_range(1, 6) + clamp(act.actor.str - 10, 0, 99);
					act.target.hp -= dam;
					addMessage(c.nam + " hits " + act.target.nam + " for " + string(dam));
				}
				
			}
			
			
			if(act.action == "Shoot"){
				if(act.target == noone || act.target.hp < 1){
					act.target = newMobTarget(false);
				}
				if(act.target != noone){
					var dam = irandom_range(1, 6);
					act.target.hp -= dam;
					addMessage(c.nam + " shoots " + act.target.nam + " for " + string(dam));
					
				}
				
			}
			
			
			
			
			
		} else {
			
			//assume melee
			
			if(charCanBeTargeted(party[0]) || charCanBeTargeted(party[1]) || charCanBeTargeted(party[2]) ){
				aniCD = 30; drawForwardChar = c;
				
				do{
					target = choose(party[0], party[1], party[2]);
				} until ( charCanBeTargeted(target) );
				
				
				var a = xCharGet(target); var b = yCharGet(target);
				instance_create_depth(a + 32, b + 32, layerChar - 1, c.meleeImg);
				
				var dam = irandom_range(c.damMin, c.damMax);
				target.hp -= dam;
				addMessageCol(c.nam + " hits " + target.nam + " for " + string(dam), c_fuchsia);
				
				
				
			} else {
				//do nothing
			}
			
			
			
			
			//roll action on the spot
			/*var act = {
				actor: c,
				action: actionWord,
				tech: actionTech,
				target: actionTarget,
			}*/
		}
	}




	battlerIndex ++;
	if(battlerIndex >= array_length(actors)){
		//end of round, check for end of combat or make next menu and clear arrays
		
		for(var i=0; i<array_length(mobs); i++){
			if(mobs[i] != noone && mobs[i].hp < 1){
				mobs[i] = noone;
			}
		}
		mobs = arrayRemoveNulls(mobs);
		
		
		if(array_length(mobs) > 0){
			battlerIndex = 0;
			battleSetup();
		} else {
			//combat won!
			addMessageCol("Heroes are victorious!", c_yellow);
			drawForwardChar = noone;
			//rewards screen
			
			menuCreate(Menu.explore);
		}
	}
	
}










function newMobTarget(meleeRangeOnly){
	var indexes = [];
	for(var i=0; i<array_length(mobs); i++){
		indexes[array_length(indexes)] = i;
	}
	indexes = array_shuffle(indexes);
	for(var i=0; i<array_length(mobs); i++){
		var ii = indexes[i];
		if(charCanBeTargeted(mobs[ii])){
			var inFront = true;
			if(mobs[ii].slot > 4 && charCanBeTargeted(mobs[ mobs[ii].slot - 5 ])){ inFront = false; }
			if(mobs[ii].slot > 9 && charCanBeTargeted(mobs[ mobs[ii].slot - 10 ])){ inFront = false; }
			
			if(!meleeRangeOnly || inFront){
				return mobs[ii];
			}
		}
	}
	return noone;
}