visible = global.easyModeEnabled;

if visible {
	delayFrames = delayFrames > 0 ? delayFrames - 1 : 0;
	frameCurrent = delayFrames > 0 ? frameCurrent: frameCurrent + 1;
}

if frameCurrent > frameLast{
	delayActive = true;
	delayFrames = 60;
	frameCurrent = 0;
}