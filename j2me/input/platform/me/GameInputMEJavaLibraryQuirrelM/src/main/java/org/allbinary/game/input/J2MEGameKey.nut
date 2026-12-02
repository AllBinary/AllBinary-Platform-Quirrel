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

::J2MEGameKey <- class(::Input) {
    static jclassname = "J2MEGameKey";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " ";

    function initFields_J2MEGameKey() {
    }
    

    function jinit_J2MEGameKey_2(key, keyName) {
        ::Input.jinit_Input_2.call(this, key, keyName);
        this.initFields_J2MEGameKey();
        local id = this.getId_0();
        if ((id >= 0)) {
            local inputFactory = ::InputFactory.getInstance_0();
            inputFactory.add_2(id, this);
        }
        return this;
    }
    

    function toString_0() {
        return ::jcall(::StringMaker().jinit_StringMaker_0().append_1("J2MEGameKey: ").append_1(::Input.toString_0.call(this)), "toString_0");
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


