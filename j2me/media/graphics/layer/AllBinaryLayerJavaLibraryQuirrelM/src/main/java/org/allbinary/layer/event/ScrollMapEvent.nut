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

::ScrollMapEvent <- class(::AllBinaryEventObject) {
    static jclassname = "ScrollMapEvent";
    static jpackage = "org.allbinary.layer.event";
    static jinterfaces = " ";
    dx = 0;
    dy = 0;

    function initFields_ScrollMapEvent() {
        this.dx = 0;
        this.dy = 0;
    }
    

    function jinit_ScrollMapEvent_1(anyType) {
        ::AllBinaryEventObject.jinit_AllBinaryEventObject_1.call(this, anyType);
        this.initFields_ScrollMapEvent();
        return this;
    }
    

    function setDx_1(dx) {
        this.dx = dx;
    }
    

    function getDx_0() {
        return this.dx;
    }
    

    function setDy_1(dy) {
        this.dy = dy;
    }
    

    function getDy_0() {
        return this.dy;
    }
    

    function setDxDy_2(dx, dy) {
        this.dx = dx;
        this.dy = dy;
    }
}


