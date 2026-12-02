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
// package org.allbinary.game.layer.capital.event

::CapitalEventHandler <- class(::BasicEventHandler) {
    static jclassname = "CapitalEventHandler";
    static jpackage = "org.allbinary.game.layer.capital.event";
    static jinterfaces = " ";

    function initFields_CapitalEventHandler() {
    }
    

    function jinit_CapitalEventHandler_0() {
        ::BasicEventHandler.jinit_BasicEventHandler_0.call(this);
        this.initFields_CapitalEventHandler();
        return this;
    }
    

    function process_2(eventObject, eventListenerInterface) {
        local capitalEventListenerInterface = (eventListenerInterface);
        capitalEventListenerInterface.onCapitalChangeEvent_1(eventObject);
    }
}


