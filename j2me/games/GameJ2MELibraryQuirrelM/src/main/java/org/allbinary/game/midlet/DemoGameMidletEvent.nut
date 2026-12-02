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
// package org.allbinary.game.midlet

::DemoGameMidletEvent <- class(::AllBinaryEventObject) {
    static jclassname = "DemoGameMidletEvent";
    static jpackage = "org.allbinary.game.midlet";
    static jinterfaces = " ";
    demoGameMidletState = null;

    function initFields_DemoGameMidletEvent() {
        ;
    }
    

    function jinit_DemoGameMidletEvent_2(anyType, demoGameMidletState) {
        ::AllBinaryEventObject.jinit_AllBinaryEventObject_1.call(this, anyType);
        this.initFields_DemoGameMidletEvent();
        this.demoGameMidletState = demoGameMidletState;
        return this;
    }
    

    function init_1(anyType) {
        this.setSource_1(anyType);
    }
    

    function setDemoGameMidletState_1(demoGameMidletState) {
        this.demoGameMidletState = demoGameMidletState;
    }
    

    function getDemoGameMidletState_0() {
        return this.demoGameMidletState;
    }
}


