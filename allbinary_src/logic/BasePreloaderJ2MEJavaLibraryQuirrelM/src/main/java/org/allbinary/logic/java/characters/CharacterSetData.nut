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
// package org.allbinary.logic.java.characters

::CharacterSetData <- class(::JObject) {
    static jclassname = "CharacterSetData";
    static jpackage = "org.allbinary.logic.java.characters";
    static jinterfaces = " ";
    static jclinitstate = [0, "CharacterSetData"];
    US_ASCII = null;
    ISO_8859_1 = null;
    UTF_8 = null;
    UTF_16 = null;
    UTF_16BE = null;
    UTF_16LE = null;

    function initFields_CharacterSetData() {
        this.US_ASCII = "US-ASCII";
        this.ISO_8859_1 = "ISO-8859-1";
        this.UTF_8 = "UTF-8";
        this.UTF_16 = "UTF-16";
        this.UTF_16BE = "UTF-16BE";
        this.UTF_16LE = "UTF-16LE";
    }
    function staticGet_instance() {
        if (::CharacterSetData.jclinitstate[0] != 3) {
            ::jclinit(::CharacterSetData);
            if (!("CharacterSetData.instance" in ::jstatic)) {
                ::jstatic["CharacterSetData.instance"] <- null;
                ::jstatic["CharacterSetData.instance"] <- ::CharacterSetData().jinit_CharacterSetData_0();
            }
        }
        return ::jstatic["CharacterSetData.instance"];
    }
    function staticSet_instance(value) {
        if (::CharacterSetData.jclinitstate[0] != 3) ::jclinit(::CharacterSetData);
        ::jstatic["CharacterSetData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::CharacterSetData, ["instance"]);
    }
    

    function getInstance_0() {
        return ::CharacterSetData.staticGet_instance();
    }
    

    function jinit_CharacterSetData_0() {
        if (::CharacterSetData.jclinitstate[0] != 3) ::jclinit(::CharacterSetData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CharacterSetData();
        return this;
    }
}


