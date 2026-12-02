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
// package org.allbinary.input.automation.module.game

::MagicGameObject <- class(::MeteredGameObject) {
    static jclassname = "MagicGameObject";
    static jpackage = "org.allbinary.input.automation.module.game";
    static jinterfaces = " MagicGameObjectInterface ";
    MP_LABEL = null;

    function initFields_MagicGameObject() {
        this.MP_LABEL = "MP:";
    }
    

    function jinit_MagicGameObject_4(bufferedImage, minX, maxX, y) {
        ::MeteredGameObject.jinit_MeteredGameObject_4.call(this, bufferedImage, minX, maxX, y);
        this.initFields_MagicGameObject();
        return this;
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::CommonSeps.getInstance_0().NEW_LINE);
        stringBuffer.append_1(this.MP_LABEL);
        stringBuffer.append_1(::MeteredGameObject.toString_0.call(this));
        return ::jcall(stringBuffer, "toString_0");
    }
}


