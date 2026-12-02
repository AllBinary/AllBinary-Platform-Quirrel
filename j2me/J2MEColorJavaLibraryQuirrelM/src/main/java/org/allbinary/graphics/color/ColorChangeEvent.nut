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

::ColorChangeEvent <- class(::AllBinaryEventObject) {
    static jclassname = "ColorChangeEvent";
    static jpackage = "org.allbinary.graphics.color";
    static jinterfaces = " ";
    basicColor = null;

    function initFields_ColorChangeEvent() {
        this.basicColor = ::BasicColorFactory.getInstance_0().WHITE;
    }
    

    function jinit_ColorChangeEvent_1(anyType) {
        ::AllBinaryEventObject.jinit_AllBinaryEventObject_1.call(this, anyType);
        this.initFields_ColorChangeEvent();
        return this;
    }
    

    function setBasicColorP_1(basicColor) {
        this.basicColor = basicColor;
    }
    

    function getBasicColorP_0() {
        return this.basicColor;
    }
}


