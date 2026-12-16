global.paused = false;
global.pauseDisabled  = false;

global.options = {
	musicVolume: 1,
	volume: 1,
	filterEnabled: 0,
	filterIndex: 0
}

pauseEasyModeInstance = instance_create_layer(0,0,layer,oPauseEasyMode);

boxColor = c_black;
textColor = #d14d19;
textBoxWidth = 1000;
textBoxHeight = 900;
xpadding = 40;
ypadding = 20;

upgradeIcons = [sUpgradeIcon_Climb, sUpgradeIcon_FastClimb, sUpgradeIcon_SlowMo, sUpgradeIcon_DoubleSlash, sUpgradeIcon_Ceiling]

password = 0;