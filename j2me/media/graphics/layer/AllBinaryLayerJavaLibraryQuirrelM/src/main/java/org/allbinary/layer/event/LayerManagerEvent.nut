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
// package org.allbinary.layer.event

::LayerManagerEvent <- class(::AllBinaryEventObject) {
    static jclassname = "LayerManagerEvent";
    static jpackage = "org.allbinary.layer.event";
    static jinterfaces = " ";
    layerInterface = null;
    crud = null;

    function initFields_LayerManagerEvent() {
        this.layerInterface = ::AllBinaryLayer.staticGet_NULL_ALLBINARY_LAYER();
        ;
    }
    

    function jinit_LayerManagerEvent_2(layerManager, crud) {
        ::AllBinaryEventObject.jinit_AllBinaryEventObject_1.call(this, layerManager);
        this.initFields_LayerManagerEvent();
        this.crud = crud;
        return this;
    }
    

    function getLayerInterface_0() {
        return this.layerInterface;
    }
    

    function setLayerInterface_1(layerInterface) {
        this.layerInterface = layerInterface;
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1("LayerManagerEvent: \n");
        stringBuffer.append_1("LayerInterface: ");
        stringBuffer.append_1(::jcall(this.getLayerInterface_0(), "toString_0"));
        stringBuffer.append_1("\nCRUD: ");
        stringBuffer.append_1(this.crud);
        return ::jcall(stringBuffer, "toString_0");
    }
}


