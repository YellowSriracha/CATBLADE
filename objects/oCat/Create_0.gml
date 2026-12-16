#macro catwalkspeed 3
#macro defaultgrav 0.1
#macro slashspeed 15
#macro tilewidth 16
#macro attackrange 100
climbSpeed = 1;
//Player Inputs
inputR = 0;
inputL = 0;
inputU = 0;
inputD = 0;
inputA = 0;
inputM = 0;
inputXdir = 0;
inputYdir = 0;

//Direction and buffers
alive = true;
dir = 1;
onWall = false;
onCeiling = false;
jumpBuffer = false;

//Targeting and Attacking flags
targetEnemy = noone;
slashesReady = 0;
slashing = false;

//Pause flag
paused = false;

global.slowmoActive = false;
SLOWMOMAX = 120
slowmoDuration = SLOWMOMAX;

storedState = PlayerState.GROUND;
//State
enum PlayerState {
	GROUND,
	AIR,
	WALL,
	SLASH,
	CEILING,
	PAUSED
}
state = PlayerState.GROUND;

//Physics and Velocity
grav = defaultgrav;
spd = 0;
xsp = 0;
ysp = 0;

footstepTimer = 5;
global.pauseDisabled = false;

//Animation Frame Indexes
frameData = {
	idle: {
		first: 0,
		last: 14,
	},
	run:{
		first: 14,
		last:22,
	},
	air: {	
		hold: 22,
	},
	wall: {
		hold: 23	
	},
	wallrun:{	
		first: 24,
		last: 29
	}
}


respawnPointX = x;
respawnPointY = y;
//Spawn in in a room transition is occurring
if global.roomTransition {
	SetSpawnPoint();
}



//Collision object pointers
collisionMapID= layer_tilemap_get_id(layer_get_id("CollisionMap"));
collidables = [collisionMapID, oGround];


//CURSED MOVE FUNCTION NEEDS WORK
function move(){
	if !onWall {
		if !onGround() and !onCeiling{
			ysp += grav;
		}
		//X Collision
		if place_meeting(x+xsp,y,collidables) {
			snapToWall()
			xsp = 0;

			if global.unlockables.climb{
				ysp = 0
				onWall = true;
				onCeiling = false;
				scrSfxLanding();
			}
		}
		x += xsp;
		//Y collision
		if onCeiling {
			if !place_meeting(x,y-1,collidables) or inputYdir == 1{
				onCeiling = false;	
				ysp = 0;
			}
		}
		
		var _onGroundBefore = onGround();
		
		if place_meeting(x,y+ysp,collidables){
			if ysp > 0 and !onGround(){
				_landing = true;
				snapToGround();
			}
			if ysp < 0 {
				snapToCeiling();
				if global.unlockables.ceilingclimb {
					onCeiling = true;	
				}
			}
			ysp = 0;
		}
		
		
		y+=ysp;
		if _onGroundBefore == false and onGround() == true{
			scrSfxLanding();
		}
	} else if onWall {
		xsp = 0;	
		
		//Y Collision
		if place_meeting(x,y+ysp,collidables) {
			
			if ysp > 0 {
				//onWall = false;
				if ysp >0 {
					snapToGround();
				} 
			} else if ysp < 0{
				snapToCeiling();
			}	
			ysp = 0;	
		}
		//If not facing wall, let go
		if !place_meeting(x+dir,y+ysp,collidables){
			onWall = false;	
			if place_meeting(x,y-1,collidables) and global.unlockables.ceilingclimb{
				onCeiling = true;	
			}
		}
		y+=ysp;
	}
}

function stateChange(_state){
	image_speed = 1;
	image_yscale = 1;
	switch(_state){
		case PlayerState.GROUND:
			slashesReady = 1;
			if global.unlockables.doubleslash{
				slashesReady = 2;	
			}
			image_index = frameData.idle.first;
		break;
		case PlayerState.AIR:
			//dir = inputXdir;
			image_index = frameData.air.hold;
			image_xscale = inputXdir == 0 ? dir : inputXdir;
		break;
		case PlayerState.WALL:
			slashesReady = 1;
			if global.unlockables.doubleslash{
				slashesReady = 2;	
			}
			dir = inputXdir == 0 ? dir : inputXdir;
			image_index = frameData.wall.hold;
		break;
		case PlayerState.CEILING:
			slashesReady = 1;
			if global.unlockables.doubleslash{
				slashesReady = 2;	
			}
			dir = inputXdir == 0 ? dir : inputXdir;
			image_index = frameData.wall.hold;
		break;
		case PlayerState.SLASH:
			scrPlaySound(sfxCatAngry);
			scrPlaySound(sfxSlice);
			slashesReady -= 1;
			slashing = true;
			onWall = false;
			onCeiling = false;
			var _angle = point_direction(x,y,targetEnemy.x,targetEnemy.y);
			xsp = lengthdir_x(slashspeed,_angle);
			ysp = lengthdir_y(slashspeed,_angle);
			alarm[0] = 30;
		break;
		case PlayerState.PAUSED:
			image_speed = 0;
			storedState = state;
		break;
	}
	state = _state;	
}

function jumpCheck(){
	if jumpBuffer {
		if onWall {
			xsp = -catwalkspeed*dir;	
		}
		onWall = false;
		ysp = -4;
	}
}

function takeInput(){
	inputXdir = inputR - inputL;
	inputYdir = inputD - inputU;
	dir = (inputXdir == 0) ? dir: inputXdir;
}

function applyXInput(){
	var _spd = catwalkspeed;
	if onCeiling _spd = climbSpeed;
	if inputXdir == 1 {
		xsp = _spd;
	} else if inputXdir == -1 {
		xsp = -_spd;
	} else {
		xsp =0;	
	}
}


function applyYInput(){
	if inputYdir == 1 {
		ysp = climbSpeed;
	} else if inputYdir == -1 {
		ysp = -climbSpeed;
	} 
}

function snapToGround(){
	var _startY = floor(y);
	for (var i = 0; i<tilewidth;i++){
		if place_meeting(x, _startY+i,collidables){
			y = _startY+i-1;
			return 1;
		}
	}
	y = _startY;
	return 0;
}

function snapToWall(_dir = dir){
	var _startX = 0
	if _dir == 1{
		_startX = floor(x);
	} else if _dir == -1{
		_startX = ceil(x);
	}
	
	for (var i = 0; i<tilewidth;i++){
		if place_meeting(_startX+(_dir*i),y,collidables){
			x = _startX+(_dir*(i-1));
			return 1;
		}
	}
	x = _startX;
	return 0;
}

function snapToCeiling(){
	var _startY = ceil(y);
	for (var i = 0; i<tilewidth;i++){
		if place_meeting(x, _startY-i,collidables){
			y = _startY-i+1;
			return 1;
		}
	}
	y = _startY;
	return 0;
}

//Returns if player is touching ground
function onGround(){
	if place_meeting(x,y+1,collidables){
		return true;	
	}
	return false;
}

//Spawns the player in the correct position by referencing the Map Controller
function SetSpawnPoint(){
	if global.mapController.roomSide % 2 == 0 {
		if global.mapController.roomSide == 2 {
			x = 20;
		} else {
			x = room_width - 20;	
		}
		y = global.mapController.roomSpawnY;
	} else {
		if global.mapController.roomSide == 1 {
			y = 20;
		} else {
			y = room_height - 20;	
		}
		x = global.mapController.roomSpawnX;	
	}
	ysp = global.mapController.roomSpawnYsp;
	global.roomTransition = false;
	onWall = global.mapController.roomTransitionOnWall;
	onCeiling = global.mapController.roomTransitionOnCeiling;
	if onWall {
		dir = global.mapController.roomTransitionDir;
	}
}

function die(_direction = undefined){
	if !alive return 1;
	
	if instance_exists(oLivesCounter){
		with oLivesCounter {
			loseLife();
		}
	}
	if instance_exists(oRespawnPointBossFight){
		var _chose = -1;
		for (var i = 0; i < instance_number(oRespawnPointBossFight); i++){
			with instance_find(oRespawnPointBossFight,i){
				if distance_to_object(oFinalBossPaw) > 40 {
					_chose = i;	
					oCat.respawnPointX = x;
					oCat.respawnPointY = y;
					i = instance_number(oRespawnPointBossFight)+1;
				}
				
			}
		}
	}
	var _body = instance_create_layer(x,y,layer,oCatBody);
	if _direction != undefined {
		with _body {
			setDirection(_direction);
		}
	}
	alive = false;
	scrPlaySound(sfxDeathMeow,,,random_range(0.7,1.5))
	grav = defaultgrav;
	slashing = false;
	alarm[0] = -1;
	stateChange(PlayerState.GROUND);
	xsp = 0;
	ysp = 0;
	if global.slowmoActive{
		scrEndSlowMo();
		slowmoDuration = 0;
	}
	x = respawnPointX;
	y = respawnPointY;
	scrOnDeath();
	
}	

function pause() {
	stateChange(PlayerState.PAUSED);
	paused = true;
}

function unpause() {
	sprite_index = sCatAlt;
	image_speed = 1;
	paused = false;
	state = storedState;
}

function determineRespawnPoint(){
	if !instance_exists(oRespawnPoint){
		return {x,y};
	}
	for (var i = 0; i < instance_number(oRespawnPoint); i++){
		var _this = instance_find(oRespawnPoint,i);
		if _this.isActive(){
			return _this.getPosition();	
		}
	}
	return {x,y};
}

function updateGlobalPlayerPosition(){
	global.globalPlayerPositionX = x;
	global.globalPlayerPositionY = y;
}

/// @function						checkTargetValid(message);
/// @param {ID.Instance}  _target	The id of the target to check
/// @description					Checks if a target is valid as an attack target.
function checkTargetValid(_target = noone){
	if _target == oFinalBossHead {
		return oFinalBossHead.hitstunFrames <= 0;
	}
	if _target == oEnemyTurret return false;
	if _target == noone return false;
	
	if onWall {
		if dir == 1 and _target.x > x {
			return false;	
		}
		if dir == -1 and _target.x < x {
			return false;	
		}
	}
	if onCeiling{
		if _target.y < y return false;	
	}
	return !collision_line(x,y,_target.x, _target.y, collidables,1,0);	
}

if onCeiling{
	stateChange(PlayerState.CEILING);
} else if onWall {
	stateChange(PlayerState.WALL);
} else {
	stateChange(PlayerState.GROUND);
}