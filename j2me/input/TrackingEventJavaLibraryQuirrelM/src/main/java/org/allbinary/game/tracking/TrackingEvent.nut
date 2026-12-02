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
// package org.allbinary.game.tracking

::TrackingEvent <- class(::AllBinaryEventObject) {
    static jclassname = "TrackingEvent";
    static jpackage = "org.allbinary.game.tracking";
    static jinterfaces = " ";
    layerInterface = null;

    function initFields_TrackingEvent() {
        this.layerInterface = ::AllBinaryLayer.staticGet_NULL_ALLBINARY_LAYER();
    }
    

    function jinit_TrackingEvent_1(allBinaryLayerInterface) {
        ::AllBinaryEventObject.jinit_AllBinaryEventObject_1.call(this, allBinaryLayerInterface);
        this.initFields_TrackingEvent();
        if ((allBinaryLayerInterface != ::TrackingEventHandler.getInstance_0())) {
            this.setLayerInterface_1(allBinaryLayerInterface);
        }
        return this;
    }
    

    function init_1(anyType) {
        this.setSource_1(anyType);
    }
    

    function getLayerInterface_0() {
        return this.layerInterface;
    }
    

    function setLayerInterface_1(layerInterface) {
        this.layerInterface = layerInterface;
    }
    

    function setLayerInterfaceForCircularStaticPool_1(layerInterface) {
        this.layerInterface = layerInterface;
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1("TrackingEvent: \n");
        stringBuffer.append_1("LayerInterface: ");
        stringBuffer.append_1(::jcall(this.layerInterface, "toString_0"));
        return ::jcall(stringBuffer, "toString_0");
    }
}


