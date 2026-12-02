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
// package org.allbinary.canvas

::CustomGameMenuUtil <- class(::JObject) {
    static jclassname = "CustomGameMenuUtil";
    static jpackage = "org.allbinary.canvas";
    static jinterfaces = " ";

    function initFields_CustomGameMenuUtil() {
    }

    function jinit_CustomGameMenuUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CustomGameMenuUtil();
        return this;
    }
    

    function add_1(canvas) {
        local gameCommandsFactory = ::GameCommandsFactory.getInstance_0();
        if (::AppletUtil.isAppletLoader_1(canvas)) {
        } else if (::J2MEUtil.isHTML_0()) {
        } else {
            canvas.addCommand_1(gameCommandsFactory.EXIT_COMMAND);
        }
    }
}


