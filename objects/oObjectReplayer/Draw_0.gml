
var _this = frames[frameCurrent];

var _fadeDuration = 30;
var _fadeStart = frameLast-_fadeDuration;

var _alphaMax = 0.8;
var _alpha = (frameCurrent-_fadeDuration) / _fadeDuration;	

if frameCurrent > _fadeStart{
	_alpha = _alphaMax * (((frameLast - frameCurrent)/_fadeDuration))
} else {
	_alpha =  min(_alphaMax,(frameCurrent-_fadeDuration) / _fadeDuration);	
}
_alpha = max(0,_alpha);

//if _this.imgIndex >= oCat.frameData.wall.hold and _this.imgIndex <= oCat.frameData.wallrun.last {
//	_
//}

draw_sprite_ext(_this.spriteIndex, _this.imgIndex, _this.xPos, _this.yPos,_this.xScale,_this.yScale,0,#a3e2ec,_alpha);