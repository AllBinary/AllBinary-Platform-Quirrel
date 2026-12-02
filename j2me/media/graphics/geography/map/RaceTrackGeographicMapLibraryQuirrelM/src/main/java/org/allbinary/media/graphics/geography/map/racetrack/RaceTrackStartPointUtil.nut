/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack

::RaceTrackStartPointUtil <- class(::JObject) {
    static jclassname = "RaceTrackStartPointUtil";
    static jpackage = "org.allbinary.media.graphics.geography.map.racetrack";
    static jinterfaces = " ";

    function initFields_RaceTrackStartPointUtil() {
    }

    function jinit_RaceTrackStartPointUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_RaceTrackStartPointUtil();
        return this;
    }
    

    function get_3(geographicMapInterface, pathFindingInfo, index) {
        local list = pathFindingInfo.getStartPathFindingNodeList_0();
        local startPathFindingNode = list.get_1(index);
        local geographicMapCellPosition = startPathFindingNode.geographicMapCellPosition;
        local point = geographicMapCellPosition.getPoint_0();
        return ::PointFactory.getInstance_0().createXY_2(point.getX_0(), ::jint(point.getY_0() + geographicMapInterface.getAllBinaryTiledLayer_0().getHalfCellHeight_0()));
    }
}


