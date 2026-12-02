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
// package org.allbinary.graphics.j2me.workarea.tools.event

::MyGraphicItemEvent <- class(::EventObject) {
    static jclassname = "MyGraphicItemEvent";
    static jpackage = "org.allbinary.graphics.j2me.workarea.tools.event";
    static jinterfaces = " ";

    function initFields_MyGraphicItemEvent() {
    }
    

    function jinit_MyGraphicItemEvent_1(source) {
        ::EventObject.jinit_EventObject_1.call(this, source);
        this.initFields_MyGraphicItemEvent();
        return this;
    }
    

    function getSource_0() {
        return ::EventObject.getSource_0.call(this);
    }
    

    function toString_0() {
        return ::EventObject.toString_0.call(this);
    }
    

    function getCommand_0() {
        local myEventSource = this.getSource_0();
        return myEventSource.getCommand_0();
    }
    

    function getTreeNode_0() {
        local myEventSource = this.getSource_0();
        return myEventSource.getTreeNode_0();
    }
    

    function getAngle_0() {
        local myEventSource = this.getSource_0();
        return myEventSource.getAngle_0();
    }
}


