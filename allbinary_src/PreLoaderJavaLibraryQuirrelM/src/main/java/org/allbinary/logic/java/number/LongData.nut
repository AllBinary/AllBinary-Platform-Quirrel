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

::LongData <- class(::JObject) {
    static jclassname = "LongData";
    static jpackage = "org.allbinary.logic.java.number";
    static jinterfaces = " ";

    function initFields_LongData() {
    }
    function staticGet_MAX_LONG_LENGTH() {
        if (!("LongData.MAX_LONG_LENGTH" in ::jstatic)) {
            ::jstatic["LongData.MAX_LONG_LENGTH"] <- 0;
            ::jstatic["LongData.MAX_LONG_LENGTH"] <- ::jcall(::jcall(::Long.staticGet_MAX_VALUE(), "toString_0"), "length_0");
        }
        return ::jstatic["LongData.MAX_LONG_LENGTH"];
    }
    function staticSet_MAX_LONG_LENGTH(value) {
        ::jstatic["LongData.MAX_LONG_LENGTH"] <- value;
        return value;
    };
    

    function jinit_LongData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LongData();
        return this;
    }
}


