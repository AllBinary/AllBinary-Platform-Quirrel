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
// package org.allbinary.graphics.color

::ColorChangeEventHandler <- class(::BasicEventHandler) {
    static jclassname = "ColorChangeEventHandler";
    static jpackage = "org.allbinary.graphics.color";
    static jinterfaces = " ";

    function initFields_ColorChangeEventHandler() {
    }
    function staticGet_eventHandler() {
        if (!("ColorChangeEventHandler.eventHandler" in ::jstatic)) {
            ::jstatic["ColorChangeEventHandler.eventHandler"] <- null;
            ::jstatic["ColorChangeEventHandler.eventHandler"] <- ::ColorChangeEventHandler().jinit_ColorChangeEventHandler_0();
        }
        return ::jstatic["ColorChangeEventHandler.eventHandler"];
    }
    function staticSet_eventHandler(value) {
        ::jstatic["ColorChangeEventHandler.eventHandler"] <- value;
        return value;
    };
    

    function jinit_ColorChangeEventHandler_0() {
        ::BasicEventHandler.jinit_BasicEventHandler_0.call(this);
        this.initFields_ColorChangeEventHandler();
        return this;
    }
    

    function getInstance_0() {
        return ::ColorChangeEventHandler.staticGet_eventHandler();
    }
}


