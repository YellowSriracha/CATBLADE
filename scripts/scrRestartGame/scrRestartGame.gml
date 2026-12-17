function scrRestartGame(){
	with global.unlockSystem {
		resetUnlocks();
		resetCollectibles();
	}
	global.saveData = {
		roomID: RoomIntro,
		gameTime: 0,
		unlocks : variable_clone(global.unlockables),
		collectibles : variable_clone(global.collectibles),
		mapEvents:  []
	}
	array_copy(global.saveData.mapEvents,0,global.mapEvents,0,array_length(global.mapEvents));
	global.gameTime = 0;
	global.mapController.lookup = true;
	room_goto(rmMainMenu);
}