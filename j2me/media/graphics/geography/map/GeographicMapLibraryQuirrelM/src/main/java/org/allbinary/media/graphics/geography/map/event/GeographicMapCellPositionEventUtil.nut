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
// package org.allbinary.media.graphics.geography.map.event

::GeographicMapCellPositionEventUtil <- class(::JObject) {
    static jclassname = "GeographicMapCellPositionEventUtil";
    static jpackage = "org.allbinary.media.graphics.geography.map.event";
    static jinterfaces = " ";
    geographicMapCellPositionEvent = null;
    geographicMapCellPositionEventHandler = null;

    function initFields_GeographicMapCellPositionEventUtil() {
        ;
        this.geographicMapCellPositionEventHandler = ::GeographicMapCellPositionEventHandler.getInstance_0();
    }
    

    function jinit_GeographicMapCellPositionEventUtil_1(anyType) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GeographicMapCellPositionEventUtil();
        this.geographicMapCellPositionEvent = ::GeographicMapCellPositionEvent().jinit_GeographicMapCellPositionEvent_2(anyType, ::CellPositionFactory.getInstance_0().NONE);
        return this;
    }
    

    function update_1(geographicMapCellPositionTracking) {
        this.geographicMapCellPositionEvent.setGeographicMapCellPosition_1(geographicMapCellPositionTracking.getCurrentGeographicMapCellPosition_0());
        this.geographicMapCellPositionEventHandler.fireEvent_1(this.geographicMapCellPositionEvent);
    }
    

    function remove_1(geographicMapCellPositionTracking) {
        this.geographicMapCellPositionEvent.setGeographicMapCellPosition_1(geographicMapCellPositionTracking.getCurrentGeographicMapCellPosition_0());
        this.geographicMapCellPositionEventHandler.fireRemoveEvent_1(this.geographicMapCellPositionEvent);
    }
}


