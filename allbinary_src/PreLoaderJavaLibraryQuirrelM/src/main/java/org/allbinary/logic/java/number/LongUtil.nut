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
// package org.allbinary.logic.java.number

::LongUtil <- class(::JObject) {
    static jclassname = "LongUtil";
    static jpackage = "org.allbinary.logic.java.number";
    static jinterfaces = " ";

    function initFields_LongUtil() {
    }
    

    function jinit_LongUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LongUtil();
        return this;
    }
    

    function fillIn_1(end) {
        local frameStringBuffer = ::StringMaker().jinit_StringMaker_0();
        if ((::jcall(frameStringBuffer, "length_0") < ::LongData.staticGet_MAX_LONG_LENGTH())) {
            local commonPhoneStrings = ::CommonPhoneStrings.getInstance_0();
            local size = ::jint(::LongData.staticGet_MAX_LONG_LENGTH() - ::jcall(frameStringBuffer, "length_0"));
            for (local index = 0; (index < size); index++) {
                frameStringBuffer.append_1(commonPhoneStrings.ZERO);
            }
        }
        frameStringBuffer.append_1(end);
        return ::jcall(frameStringBuffer, "toString_0");
    }
}


