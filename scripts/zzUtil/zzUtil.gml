enum State {
	menu, ani, explore,
}

enum Menu {
	title, ship, erase,
	makeParty, choosePlanet,
	explore,
	battle, selectAly, selectFrontMob, selectAnyMob,
	selectItem, selectTech, battleRow,
}



enum Class {
	fighter, ninja,
	thief, samuri, paladin, bard,
	mage, priest, wizard,
}

function arrayContains(arr, val){
	for(var i=0; i<array_length(arr); i++){
		if(arr[i] == val){ return true; }
	}
	return false;
}

function arraySum(arr){
	var n = 0;
	for(var i=0; i<array_length(arr); i++){
		n += arr[i];
	}
	return n;
}

function arrayRemoveNulls(arr){
	var temp = [];
	for(var i=0; i<array_length(arr); i++){
		if(arr[i] != noone){
			temp[array_length(temp)] = arr[i];
		}
	}
	return temp;
}