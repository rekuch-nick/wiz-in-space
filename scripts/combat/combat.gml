function combat(){
	
	
	
	aniCD --;
	if(aniCD > 0){ return; }
	
	//get current actor
	var c = actors[battlerIndex];
	
	
	if(charCanAct(c)){ 
	
	
	
		if(c.isPlayerChar){
			
			var act = actionList[actors[battlerIndex].slot]
			//execute action
			
			if(act.action == "Strike"){
				if(act.target == noone || act.target.hp < 1){
					act.target = newMobTarget(true);
				}
				if(act.target != noone){
					var dam = irandom_range(1, 6) + clamp(act.actor.str - 10, 0, 99);
					act.target.hp -= dam;
				}
				
			}
			
			
			if(act.action == "Shoot"){
				if(act.target == noone || act.target.hp < 1){
					act.target = newMobTarget(false);
				}
				if(act.target != noone){
					var dam = irandom_range(1, 6);
					act.target.hp -= dam;
				}
				
			}
			
			
			
			
			
		} else {
			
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