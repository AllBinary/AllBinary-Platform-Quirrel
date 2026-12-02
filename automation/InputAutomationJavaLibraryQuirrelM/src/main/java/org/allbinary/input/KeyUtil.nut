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
// package org.allbinary.input
#allow-switch-statement

::KeyUtil <- class(::JObject) {
    static jclassname = "KeyUtil";
    static jpackage = "org.allbinary.input";
    static jinterfaces = " ";

    function initFields_KeyUtil() {
    }
    

    function jinit_KeyUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_KeyUtil();
        return this;
    }
    

    function isNormallyDisplayed_1(keyCode) {
        switch (keyCode) {
        case ::KeyEvent.staticGet_VK_SPACE():
        case ::KeyEvent.staticGet_VK_COMMA():
        case ::KeyEvent.staticGet_VK_MINUS():
        case ::KeyEvent.staticGet_VK_PERIOD():
        case ::KeyEvent.staticGet_VK_SLASH():
        case ::KeyEvent.staticGet_VK_0():
        case ::KeyEvent.staticGet_VK_1():
        case ::KeyEvent.staticGet_VK_2():
        case ::KeyEvent.staticGet_VK_3():
        case ::KeyEvent.staticGet_VK_4():
        case ::KeyEvent.staticGet_VK_5():
        case ::KeyEvent.staticGet_VK_6():
        case ::KeyEvent.staticGet_VK_7():
        case ::KeyEvent.staticGet_VK_8():
        case ::KeyEvent.staticGet_VK_9():
        case ::KeyEvent.staticGet_VK_SEMICOLON():
        case ::KeyEvent.staticGet_VK_EQUALS():
        case ::KeyEvent.staticGet_VK_A():
        case ::KeyEvent.staticGet_VK_B():
        case ::KeyEvent.staticGet_VK_C():
        case ::KeyEvent.staticGet_VK_D():
        case ::KeyEvent.staticGet_VK_E():
        case ::KeyEvent.staticGet_VK_F():
        case ::KeyEvent.staticGet_VK_G():
        case ::KeyEvent.staticGet_VK_H():
        case ::KeyEvent.staticGet_VK_I():
        case ::KeyEvent.staticGet_VK_J():
        case ::KeyEvent.staticGet_VK_K():
        case ::KeyEvent.staticGet_VK_L():
        case ::KeyEvent.staticGet_VK_M():
        case ::KeyEvent.staticGet_VK_N():
        case ::KeyEvent.staticGet_VK_O():
        case ::KeyEvent.staticGet_VK_P():
        case ::KeyEvent.staticGet_VK_Q():
        case ::KeyEvent.staticGet_VK_R():
        case ::KeyEvent.staticGet_VK_S():
        case ::KeyEvent.staticGet_VK_T():
        case ::KeyEvent.staticGet_VK_U():
        case ::KeyEvent.staticGet_VK_V():
        case ::KeyEvent.staticGet_VK_W():
        case ::KeyEvent.staticGet_VK_X():
        case ::KeyEvent.staticGet_VK_Y():
        case ::KeyEvent.staticGet_VK_Z():
        case ::KeyEvent.staticGet_VK_OPEN_BRACKET():
        case ::KeyEvent.staticGet_VK_BACK_SLASH():
        case ::KeyEvent.staticGet_VK_CLOSE_BRACKET():
        case ::KeyEvent.staticGet_VK_NUMPAD0():
        case ::KeyEvent.staticGet_VK_NUMPAD1():
        case ::KeyEvent.staticGet_VK_NUMPAD2():
        case ::KeyEvent.staticGet_VK_NUMPAD3():
        case ::KeyEvent.staticGet_VK_NUMPAD4():
        case ::KeyEvent.staticGet_VK_NUMPAD5():
        case ::KeyEvent.staticGet_VK_NUMPAD6():
        case ::KeyEvent.staticGet_VK_NUMPAD7():
        case ::KeyEvent.staticGet_VK_NUMPAD8():
        case ::KeyEvent.staticGet_VK_NUMPAD9():
        case ::KeyEvent.staticGet_VK_MULTIPLY():
        case ::KeyEvent.staticGet_VK_ADD():
        case ::KeyEvent.staticGet_VK_SEPARATER():
        case ::KeyEvent.staticGet_VK_SUBTRACT():
        case ::KeyEvent.staticGet_VK_DECIMAL():
        case ::KeyEvent.staticGet_VK_DIVIDE():
                return true;
        default:
                return false;
        }
    }
}


