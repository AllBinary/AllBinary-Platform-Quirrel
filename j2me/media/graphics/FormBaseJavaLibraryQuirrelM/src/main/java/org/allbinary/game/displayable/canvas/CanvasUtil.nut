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

::CanvasUtil <- class(::JObject) {
    static jclassname = "CanvasUtil";
    static jpackage = "org.allbinary.game.displayable.canvas";
    static jinterfaces = " ";

    function initFields_CanvasUtil() {
    }
    

    function jinit_CanvasUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CanvasUtil();
        return this;
    }
    

    function getKeyName_1(key) {
        local commonPhoneStrings = ::CommonPhoneStrings.getInstance_0();
        if ((key == ::Canvas.staticGet_UP())) {
            return commonPhoneStrings.UP;
        } else if ((key == ::Canvas.staticGet_DOWN())) {
            return commonPhoneStrings.DOWN;
        } else if ((key == ::Canvas.staticGet_RIGHT())) {
            return commonPhoneStrings.RIGHT;
        } else if ((key == ::Canvas.staticGet_LEFT())) {
            return commonPhoneStrings.LEFT;
        } else if ((key == ::Canvas.staticGet_FIRE())) {
            return commonPhoneStrings.FIRE;
        }
        return "UNKNOWN KEY";
    }
}


