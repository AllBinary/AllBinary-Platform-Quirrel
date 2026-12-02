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
// package org.allbinary.game.combat.destroy.event

::DestroyedEvent <- class(::AllBinaryEventObject) {
    static jclassname = "DestroyedEvent";
    static jpackage = "org.allbinary.game.combat.destroy.event";
    static jinterfaces = " ";
    allBinaryGameCanvas = null;
    allBinaryLayerInterface = null;

    function initFields_DestroyedEvent() {
        this.allBinaryGameCanvas = ::NullGameCanvas.getInstance_0();
        this.allBinaryLayerInterface = ::AllBinaryLayer.staticGet_NULL_ALLBINARY_LAYER();
    }
    

    function jinit_DestroyedEvent_1(combatGameCanvas) {
        ::AllBinaryEventObject.jinit_AllBinaryEventObject_1.call(this, ::DestroyedEventHandler.getInstance_0());
        this.initFields_DestroyedEvent();
        this.setAllBinaryGameCanvas_1(combatGameCanvas);
        return this;
    }
    

    function getAllBinaryGameCanvas_0() {
        return this.allBinaryGameCanvas;
    }
    

    function getLayerInterface_0() {
        return this.allBinaryLayerInterface;
    }
    

    function setAllBinaryGameCanvas_1(allBinaryGameCanvas) {
        this.allBinaryGameCanvas = allBinaryGameCanvas;
    }
    

    function setLayerInterfaceForCircularStaticPool_1(allBinaryLayerInterface) {
        this.allBinaryLayerInterface = allBinaryLayerInterface;
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1("DestroyedEvent: \n");
        stringBuffer.append_1("AllBinaryLayerInterface: ");
        stringBuffer.append_1(::jcall(this.allBinaryLayerInterface, "toString_0"));
        stringBuffer.append_1("\nAllBinaryGameCanvas: ");
        stringBuffer.append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", this.getAllBinaryGameCanvas_0()));
        return ::jcall(stringBuffer, "toString_0");
    }
}


