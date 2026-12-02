/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.layer

::RTSLayerEvent <- class(::AllBinaryEventObject) {
    static jclassname = "RTSLayerEvent";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    rtsLayer = null;

    function initFields_RTSLayerEvent() {
        this.rtsLayer = ::NullPathFindingLayer.staticGet_NULL_PATH_FINDING_LAYER();
    }
    

    function jinit_RTSLayerEvent_1(rtsLayer) {
        ::AllBinaryEventObject.jinit_AllBinaryEventObject_1.call(this, rtsLayer);
        this.initFields_RTSLayerEvent();
        return this;
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1("RTSLayerEvent: \n");
        stringBuffer.append_1("RTSLayer: ");
        stringBuffer.append_1(::jcall(this.getRtsLayer_0(), "toString_0"));
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function getRtsLayer_0() {
        return this.rtsLayer;
    }
    

    function setRtsLayer_1(rtsLayer) {
        this.rtsLayer = rtsLayer;
    }
}


