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
// package org.allbinary.game

::GameAdState <- class(::GameAdStateBase) {
    static jclassname = "GameAdState";
    static jpackage = "org.allbinary.game";
    static jinterfaces = " VirtualKeyboardEventListenerInterface ";

    function initFields_GameAdState() {
    }
    

    function jinit_GameAdState_1(adConfiguration) {
        ::GameAdStateBase.jinit_GameAdStateBase_1.call(this, adConfiguration);
        this.initFields_GameAdState();
        ::VirtualKeyboardEventHandler.getInstance_0().addListenerInterface_1(this);
        return this;
    }
    

    function onVirtualKeyboardEvent_1(virtualKeyboardEvent) {
    }
    

    function onEvent_1(eventObject) {
        ::GameAdStateBase.onEvent_1.call(this, eventObject);
    }
}


