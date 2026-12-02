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
// package org.allbinary.logic.java.character

::CharArrayFactory <- class(::JObject) {
    static jclassname = "CharArrayFactory";
    static jpackage = "org.allbinary.logic.java.character";
    static jinterfaces = " ";
    zeroCharArray = null;

    function initFields_CharArrayFactory() {
        this.zeroCharArray = ::jnewarray(0, 0);
    }

    function jinit_CharArrayFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CharArrayFactory();
        return this;
    }
    function staticGet_instance() {
        if (!("CharArrayFactory.instance" in ::jstatic)) {
            ::jstatic["CharArrayFactory.instance"] <- null;
            ::jstatic["CharArrayFactory.instance"] <- ::CharArrayFactory().jinit_CharArrayFactory_0();
        }
        return ::jstatic["CharArrayFactory.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["CharArrayFactory.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::CharArrayFactory.staticGet_instance();
    }
    

    function getZeroCharArray_0() {
        return this.zeroCharArray;
    }
}


