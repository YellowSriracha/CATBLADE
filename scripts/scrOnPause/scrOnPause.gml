function scrOnPause(){
	global.pauseSystem.pauseEasyModeInstance.active = (true and !global.pauseDisabled and bootPauseShowInventory);
	global.paused = true;
	if instance_exists(oCat) {
		oCat.pause();
	}
	
	var _num = instance_number(oEnemy);
	for (var i = 0; i < instance_number(oEnemy); i++){
		var _this = instance_find(oEnemy,i);
		_this.onPause();
	}
}

function scrOnUnpause(){
	global.paused = false;
	global.pauseSystem.pauseEasyModeInstance.active = false;
	if instance_exists(oCat) {
		oCat.unpause();
	}
	
	var _num = instance_number(oEnemy);
	for (var i = 0; i < instance_number(oEnemy); i++){
		var _this = instance_find(oEnemy,i);
		_this.onUnpause();
	}
	
}