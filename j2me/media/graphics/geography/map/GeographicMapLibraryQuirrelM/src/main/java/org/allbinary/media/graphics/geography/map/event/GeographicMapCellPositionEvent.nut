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

::GeographicMapCellPositionEvent <- class(::AllBinaryEventObject) {
    static jclassname = "GeographicMapCellPositionEvent";
    static jpackage = "org.allbinary.media.graphics.geography.map.event";
    static jinterfaces = " ";
    geographicMapCellPosition = null;

    function initFields_GeographicMapCellPositionEvent() {
        this.geographicMapCellPosition = ::CellPositionFactory.getInstance_0().NONE;
    }
    

    function jinit_GeographicMapCellPositionEvent_2(anyType, geographicMapCellPosition) {
        ::AllBinaryEventObject.jinit_AllBinaryEventObject_1.call(this, anyType);
        this.initFields_GeographicMapCellPositionEvent();
        this.geographicMapCellPosition = geographicMapCellPosition;
        return this;
    }
    

    function init_1(anyType) {
        this.setSource_1(anyType);
    }
    

    function setGeographicMapCellPosition_1(geographicMapCellPosition) {
        this.geographicMapCellPosition = geographicMapCellPosition;
    }
    

    function getGeographicMapCellPosition_0() {
        return this.geographicMapCellPosition;
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1("CellPositionEvent: ");
        stringBuffer.append_1("\nGeographicMapCellPosition: ");
        stringBuffer.append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", this.getGeographicMapCellPosition_0()));
        return ::jcall(stringBuffer, "toString_0");
    }
}


