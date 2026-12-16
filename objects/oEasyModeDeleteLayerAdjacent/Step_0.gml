if global.easyModeEnabled {
	var _list = ds_list_create();
	var _count = instance_place_list(x, y, [oEnemy,oSpikeBlocks,oSpikeBlocksalt], _list, true);

	for (var i = 0; i < _count; i++) {
	    var _inst = _list[| i];
	     if (instance_exists(_inst)) {
	        instance_destroy(_inst);
	    }
	}

	ds_list_destroy(_list);
}
instance_destroy();