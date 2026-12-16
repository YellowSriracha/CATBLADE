  
if isRecording {  
  with (oCat) {
		var _xScale = onWall ? -dir : image_xscale;
		var _xOffset = dir*3;
        array_push(other.frames, {
            spriteIndex: sprite_index,
            imgIndex: image_index,
            xPos: x + _xOffset,
            yPos: y,
            xScale: _xScale,
            yScale: image_yscale,
        });
    }
}
    