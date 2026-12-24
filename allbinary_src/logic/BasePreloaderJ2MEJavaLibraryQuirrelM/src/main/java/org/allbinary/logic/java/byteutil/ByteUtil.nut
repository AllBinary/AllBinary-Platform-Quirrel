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
// package org.allbinary.logic.java.byteutil

::ByteUtil <- class(::JObject) {
    static jclassname = "ByteUtil";
    static jpackage = "org.allbinary.logic.java.byteutil";
    static jinterfaces = " ";
    static jclinitstate = [0, "ByteUtil"];

    function initFields_ByteUtil() {
    }
    function staticGet_instance() {
        if (::ByteUtil.jclinitstate[0] != 3) {
            ::jclinit(::ByteUtil);
            if (!("ByteUtil.instance" in ::jstatic)) {
                ::jstatic["ByteUtil.instance"] <- null;
                ::jstatic["ByteUtil.instance"] <- ::ByteUtil().jinit_ByteUtil_0();
            }
        }
        return ::jstatic["ByteUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::ByteUtil.jclinitstate[0] != 3) ::jclinit(::ByteUtil);
        ::jstatic["ByteUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ByteUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ByteUtil.staticGet_instance();
    }
    

    function jinit_ByteUtil_0() {
        if (::ByteUtil.jclinitstate[0] != 3) ::jclinit(::ByteUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ByteUtil();
        return this;
    }
    

    function xor_2(array_, mask) {
        local bytes = ::jnewarray(array_.len(), 0);
        local size = array_.len();
        local index = 0;
        local currentByte = 0;
        while ((index < size)) {
            currentByte = array_[index];
            bytes[index] = ::jbyte(((currentByte ^ mask)));
            index += (index != 2147483647 ? 1 : -4294967295);
        }
        return bytes;
    }
    

    function not_1(array_) {
        local bytes = ::jnewarray(array_.len(), 0);
        local size = array_.len();
        local index = 0;
        while ((index < size)) {
            bytes[index] = ::jbyte(~array_[index]);
            index += (index != 2147483647 ? 1 : -4294967295);
        }
        return bytes;
    }
    

    function xorByte_2(array_, index) {
        local mask = 0;
        if ((index == 0)) {
            mask = 1;
        }
        if ((index == 1)) {
            mask = 2;
        }
        if ((index == 2)) {
            mask = 4;
        }
        if ((index == 3)) {
            mask = 8;
        }
        if ((index == 4)) {
            mask = 16;
        }
        if ((index == 5)) {
            mask = 32;
        }
        if ((index == 6)) {
            mask = 64;
        }
        if ((index == 7)) {
            mask = ::jbyte(::jint(-127));
        }
        return this.xor_2(array_, mask);
    }
    

    function compare_2(newByteArray, oldByteArray) {
        if ((newByteArray.len() != oldByteArray.len())) {
            return false;
        } else {
        }
        local size = newByteArray.len();
        for (local index = 0; (index < size); index++) {
            if ((newByteArray[index] != oldByteArray[index])) {
                return false;
            }
        }
        return true;
    }
    

    function compareWithStats_4(newByteArray, newSize, oldByteArray, stats) {
        if ((newSize != oldByteArray.len())) {
            stats[0] = ::jint(-1);
            stats[2] = newSize;
            stats[3] = oldByteArray.len();
            return false;
        } else {
            stats[0] = newSize;
        }
        stats[1] = 0;
        local size = newSize;
        for (local index = 0; (index < size); index++) {
            if ((newByteArray[index] != oldByteArray[index])) {
                return false;
            }
            stats[1] += (stats[1] != 2147483647 ? 1 : -4294967295);
        }
        return true;
    }
}


