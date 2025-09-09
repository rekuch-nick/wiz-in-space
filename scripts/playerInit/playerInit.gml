function playerInit(){
	
	
	
	char = []; var i = 0;
	char[i] = getBlankChar();
	char[i].nam = "Protag"
	char[i].img = imgProtag;
	char[i].wep = 0;
	
	i = array_length(char);
	char[i] = getBlankChar();
	char[i].nam = "Captian"
	char[i].img = imgNPCHero;
	char[i].level[Class.fighter] = 2;
	char[i].dex = 12;
	char[i].hp = 26; char[i].hpMax = 26;
	char[i].wep = 2;
	
	i = array_length(char);
	char[i] = getBlankChar();
	char[i].nam = "Chaplain"
	char[i].img = imgNPCPriest;
	char[i].level[Class.priest] = 2;
	char[i].int = 12;
	char[i].hp = 18; char[i].hpMax = 18;
	char[i].mp = 14; char[i].mpMax = 14;
	char[i].wep = .5;
	
	i = array_length(char);
	char[i] = getBlankChar();
	char[i].nam = "Barb"
	char[i].img = imgNPCBarb;
	char[i].level[Class.fighter] = 2;
	char[i].str = 12;
	char[i].hp = 30; char[i].hpMax = 30;
	char[i].wep = 2;
	
	i = array_length(char);
	char[i] = getBlankChar();
	char[i].nam = "Bard"
	char[i].img = imgNPCBard;
	char[i].level[Class.fighter] = 2;
	char[i].str = 12;
	char[i].hp = 30; char[i].hpMax = 30;
	char[i].wep = 1;
	
	i = array_length(char);
	char[i] = getBlankChar();
	char[i].nam = "Knight"
	char[i].img = imgNPCKnight;
	char[i].level[Class.fighter] = 2;
	char[i].str = 12;
	char[i].hp = 30; char[i].hpMax = 30;
	char[i].wep = 2;

	i = array_length(char);
	char[i] = getBlankChar();
	char[i].nam = "Monk"
	char[i].img = imgNPCMonk;
	char[i].level[Class.fighter] = 2;
	char[i].str = 12;
	char[i].hp = 30; char[i].hpMax = 30;
	char[i].wep = 2;
	
	i = array_length(char);
	char[i] = getBlankChar();
	char[i].nam = "Rog"
	char[i].img = imgNPCRogue
	char[i].level[Class.thief] = 2;
	char[i].agi = 12;
	char[i].hp = 22; char[i].hpMax = 22;
	char[i].wep = 1;
	
	i = array_length(char);
	char[i] = getBlankChar();
	char[i].nam = "Sorc"
	char[i].img = imgNPCSorc;
	char[i].level[Class.mage] = 2;
	char[i].int = 12;
	char[i].hp = 18; char[i].hpMax = 18;
	char[i].mp = 14; char[i].mpMax = 14;
	char[i].wep = .5;
	
	i = array_length(char);
	char[i] = getBlankChar();
	char[i].nam = "Vamp"
	char[i].img = imgNPCVamp;
	char[i].level[Class.fighter] = 2;
	char[i].str = 12;
	char[i].hp = 30; char[i].hpMax = 30;
	char[i].wep = 2;
	
	i = array_length(char);
	char[i] = getBlankChar();
	char[i].nam = "Wiz"
	char[i].img = imgNPCWiz;
	char[i].level[Class.wizard] = 2;
	char[i].int = 12;
	char[i].hp = 18; char[i].hpMax = 18;
	char[i].mp = 14; char[i].mpMax = 14;
	char[i].wep = .5;
	
	
	
	
	
	
	
	
	party = [noone, noone, noone, noone, noone, noone];
	lastParty = [char[1], char[2], char[3], char[4], char[0], char[5]];
	
}

function getBlankChar(){
	return {
		nam: "-",
		str: 10, dex: 10, int: 10, wep: 1,
		hp: 10, hpMax: 10, mp: 10, mpMax: 10,
		img: imgBlank,
		xp: 0,
		level: [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
		buff: [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
		gear: [noone, noone, noone],
		lastBattleCur: 0, lastItemCur: 0, lastTechCur: 0,
		isPlayerChar: true,
	};
}