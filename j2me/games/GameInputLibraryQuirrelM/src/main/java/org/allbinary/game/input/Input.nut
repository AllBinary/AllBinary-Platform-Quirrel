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

::Input <- class(::JObject) {
    static jclassname = "Input";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " ";
    id = 0;
    name = null;

    function initFields_Input() {
        this.id = 0;
        this.name = ::StringUtil.getInstance_0().EMPTY_STRING;
    }
    

    function jinit_Input_2(id, name) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Input();
        this.setId_1(id);
        this.setName_1(name);
        return this;
    }
    

    function getId_0() {
        return this.id;
    }
    

    function setId_1(key) {
        this.id = key;
    }
    

    function getName_0() {
        return this.name;
    }
    

    function setName_1(keyName) {
        this.name = keyName;
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1("Name: ");
        stringBuffer.append_1(this.getName_0());
        stringBuffer.append_1(" Id: ");
        stringBuffer.appendint_1(this.getId_0());
        return ::jcall(stringBuffer, "toString_0");
    }
}


