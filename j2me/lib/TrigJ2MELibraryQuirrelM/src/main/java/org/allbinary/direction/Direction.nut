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
// package org.allbinary.direction

::Direction <- class(::JObject) {
    static jclassname = "Direction";
    static jpackage = "org.allbinary.direction";
    static jinterfaces = " ";
    static jclinitstate = [0, "Direction"];
    name = null;
    otherName = null;
    value = 0;
    frameFactor = 0;

    function initFields_Direction() {
        ;
        ;
        ;
        ;
    }
    function staticGet_directionArray() {
        if (::Direction.jclinitstate[0] != 3) {
            ::jclinit(::Direction);
            if (!("Direction.directionArray" in ::jstatic)) {
                ::jstatic["Direction.directionArray"] <- null;
                ::jstatic["Direction.directionArray"] <- ::jnewarray(13, null);
            }
        }
        return ::jstatic["Direction.directionArray"];
    }
    function staticSet_directionArray(value) {
        if (::Direction.jclinitstate[0] != 3) ::jclinit(::Direction);
        ::jstatic["Direction.directionArray"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::Direction, ["directionArray"]);
    }
    

    function jinit_Direction_4(name, otherName, value, frameFactor) {
        if (::Direction.jclinitstate[0] != 3) ::jclinit(::Direction);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Direction();
        this.name = name;
        this.otherName = otherName;
        this.value = value;
        this.frameFactor = frameFactor;
        ::Direction.staticGet_directionArray()[value] = this;
        return this;
    }
    

    function getInstance_1(direction) {
        if (::Direction.jclinitstate[0] != 3) ::jclinit(::Direction);
        return ::Direction.staticGet_directionArray()[direction];
    }
    

    function getValue_0() {
        return this.value;
    }
    

    function getFrameFactor_0() {
        return this.frameFactor;
    }
    

    function getOtherName_0() {
        return this.otherName;
    }
    

    function getName_0() {
        return this.name;
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1("Direction: ");
        stringBuffer.append_1(this.getName_0());
        stringBuffer.append_1(" Or: ");
        stringBuffer.append_1(this.getOtherName_0());
        stringBuffer.append_1(" Value: ");
        stringBuffer.appendint_1(this.value);
        return ::jcall(stringBuffer, "toString_0");
    }
}


