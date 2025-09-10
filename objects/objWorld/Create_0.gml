game_set_speed(30, gamespeed_fps);

xMouseLast = mouse_x;
yMouseLast = mouse_y;
xInLast = 0; yInLast = 0;
icd = 1;
mouseInPrio = true;
input();
playerInit();



layerChar = -5000;
layerScreen = -8000;
layerMenu = -9000;
depth = layerChar;

bg = instance_create_depth(0, 0, -100, objScreenTitle);

menuCreate(Menu.title);
cursor = 0;
lastShipCur = 0;
partyCreateSlot = 0;
world = 0; zone = 0; zoneProgress = 0; inWorld = false;
drawParty = false;
for(var i=0; i<15; i++){ ww.mobs[i] = noone; }
inBattle = false;
selectingEnemy = false;
selectingEnemyFrontOnly = false;
actionWord = "";
actionTarget = noone;
actionItem = noone;
actionTech = "";
actionList = [];
aniCD = 0;
aniCDMax = 30;
messageLog = [];
drawForwardChar = noone;


xOff = choose(-1, 0, 1);
yOff = choose(-1, 0, 1);

