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
// package org.allbinary.logic.math

::PrimitiveLongSingleton <- class(::JObject) {
    static jclassname = "PrimitiveLongSingleton";
    static jpackage = "org.allbinary.logic.math";
    static jinterfaces = " ";
    static jclinitstate = [0, "PrimitiveLongSingleton"];
    UNK = null;
    NUMBER_ARRAY = null;
    NUMBER_CHAR_ARRAY = null;
    NUMBER_CHAR_ARRAYS = null;
    ZERO = null;

    function initFields_PrimitiveLongSingleton() {
        this.UNK = ['U', 'n', 'k'];
        this.NUMBER_ARRAY = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9];
        this.NUMBER_CHAR_ARRAY = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'];
        this.NUMBER_CHAR_ARRAYS = [['0'], ['1'], ['2'], ['3'], ['4'], ['5'], ['6'], ['7'], ['8'], ['9']];
        this.ZERO = [this.NUMBER_CHAR_ARRAY[0]];
    }

    function jinit_PrimitiveLongSingleton_0() {
        if (::PrimitiveLongSingleton.jclinitstate[0] != 3) ::jclinit(::PrimitiveLongSingleton);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PrimitiveLongSingleton();
        return this;
    }
    function staticGet_instance() {
        if (::PrimitiveLongSingleton.jclinitstate[0] != 3) {
            ::jclinit(::PrimitiveLongSingleton);
            if (!("PrimitiveLongSingleton.instance" in ::jstatic)) {
                ::jstatic["PrimitiveLongSingleton.instance"] <- null;
                ::jstatic["PrimitiveLongSingleton.instance"] <- ::PrimitiveLongSingleton().jinit_PrimitiveLongSingleton_0();
            }
        }
        return ::jstatic["PrimitiveLongSingleton.instance"];
    }
    function staticSet_instance(value) {
        if (::PrimitiveLongSingleton.jclinitstate[0] != 3) ::jclinit(::PrimitiveLongSingleton);
        ::jstatic["PrimitiveLongSingleton.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::PrimitiveLongSingleton, ["instance"]);
    }
    

    function getInstance_0() {
        return ::PrimitiveLongSingleton.staticGet_instance();
    }
    

    function getNumberFromChar_1(numberAsChar) {
        local size = this.NUMBER_CHAR_ARRAY.len();
        for (local index = 0; (index < size); index++) {
            if ((this.NUMBER_CHAR_ARRAY[index] == numberAsChar)) {
                return this.NUMBER_ARRAY[index];
            }
        }
        throw ::Exception().jinit_Exception_1(::jcall(::StringMaker().jinit_StringMaker_0().append_1("numberAsChar was not in array: ").appendchar_1(numberAsChar), "toString_0"));
    }
}


