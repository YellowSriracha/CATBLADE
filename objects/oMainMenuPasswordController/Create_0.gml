text = "";
t= 0;

checkPassword = function(){
	if !scrPasswordEnter(text){
		scrPlaySound(sfxDenyBeep);
	} else {
		global.mapIndex = scrGetRoomIndex(global.saveData.roomID);
		room_goto(global.saveData.roomID)	
		
	}
}