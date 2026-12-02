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
// package org.allbinary.graphics.j2me.workarea.canvas

::CanvasTreeLabel <- class(::JObject) {
    static jclassname = "CanvasTreeLabel";
    static jpackage = "org.allbinary.graphics.j2me.workarea.canvas";
    static jinterfaces = " ";
    label = null;

    function initFields_CanvasTreeLabel() {
        ;
    }
    

    function jinit_CanvasTreeLabel_1(str) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CanvasTreeLabel();
        this.label = str;
        return this;
    }
    

    function toString_0() {
        return this.label;
    }
}


