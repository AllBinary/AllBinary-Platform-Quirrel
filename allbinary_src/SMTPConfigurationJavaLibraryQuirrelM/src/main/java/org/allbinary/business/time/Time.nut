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
// package org.allbinary.business.time

::Time <- class(::JObject) {
    static jclassname = "Time";
    static jpackage = "org.allbinary.business.time";
    static jinterfaces = " ";
    timeLong = null;

    function initFields_Time() {
        ;
    }
    

    // jquirrel overload: String
    function jinit_Time_1(time) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Time();
        this.timeLong = time;
        return this;
    }
    

    // jquirrel overload: long
    // Quirrel: jinit_Time_1 (time) left out: Java overloads with the same arity and the same body as the jinit_Time_1 above (Quirrel rejects a duplicate class member)
    

    function getLong_0() {
        return this.timeLong;
    }
    

    function getlong_0() {
        return ::jcall(this.timeLong, "longValue_0");
    }
    

    function toString_0() {
        return ::jcall(this.getLong_0(), "toString_0");
    }
}


