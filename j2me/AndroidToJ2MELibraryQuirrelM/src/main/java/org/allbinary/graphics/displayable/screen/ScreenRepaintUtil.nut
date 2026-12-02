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
// package org.allbinary.graphics.displayable.screen

::ScreenRepaintUtil <- class(::JObject) {
    static jclassname = "ScreenRepaintUtil";
    static jpackage = "org.allbinary.graphics.displayable.screen";
    static jinterfaces = " ";

    function initFields_ScreenRepaintUtil() {
    }

    function jinit_ScreenRepaintUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ScreenRepaintUtil();
        return this;
    }
    

    function repaint_1(displayable) {
        local canvas = displayable;
        canvas.repaint_0();
    }
}


