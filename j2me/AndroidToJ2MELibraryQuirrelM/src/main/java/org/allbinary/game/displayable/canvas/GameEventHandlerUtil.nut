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
// package org.allbinary.game.displayable.canvas

::GameEventHandlerUtil <- class(::JObject) {
    static jclassname = "GameEventHandlerUtil";
    static jpackage = "org.allbinary.game.displayable.canvas";
    static jinterfaces = " ";

    function initFields_GameEventHandlerUtil() {
    }

    function jinit_GameEventHandlerUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GameEventHandlerUtil();
        return this;
    }
    

    function removeAllListeners_0() {
        ::BasicMotionGesturesHandler.getInstance_0().removeAllListeners_0();
        ::GameKeyEventHandler.getInstance_0().removeAllListeners_0();
        ::GameInputMotionEventProcessorFactory.getInstance_0().addListener_0();
    }
}


