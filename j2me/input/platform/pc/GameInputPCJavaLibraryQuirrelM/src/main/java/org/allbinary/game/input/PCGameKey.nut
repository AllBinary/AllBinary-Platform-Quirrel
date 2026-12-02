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
// package org.allbinary.game.input

::PCGameKey <- class(::Input) {
    static jclassname = "PCGameKey";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " ";

    function initFields_PCGameKey() {
    }
    

    function jinit_PCGameKey_2(keyCode, name) {
        ::Input.jinit_Input_2.call(this, keyCode, name);
        this.initFields_PCGameKey();
        local id = this.getId_0();
        if ((id >= 0)) {
            ::InputFactory.getInstance_0().add_2(id, this);
        }
        return this;
    }
    

    function toString_0() {
        return ("PCGameKey: " + ::Input.toString_0.call(this));
    }
    

    function getString_1(keyCode) {
        local input = ::InputFactory.getInstance_0().getInstanceById_1(keyCode);
        if ((input != null)) {
            return ::jcall(input, "getName_0");
        } else {
            return ::StringUtil.getInstance_0().EMPTY_STRING;
        }
    }
}


