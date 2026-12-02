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
// package org.allbinary.logic.communication.log

//NoPlatform
::PreLogUtil <- class(::JObject) {
    static jclassname = "PreLogUtil";
    static jpackage = "org.allbinary.logic.communication.log";
    static jinterfaces = " ";

    function initFields_PreLogUtil() {
    }
    

    function jinit_PreLogUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PreLogUtil();
        return this;
    }
    

    function put_3(specialMessage, anyType, functionName) {
        ::PreLogUtil.putOE_4(specialMessage, anyType, functionName, ::NullUtil.getInstance_0().NULL_OBJECT);
    }
    

    function putOE_4(specialMessage, anyType, functionName, exception) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function putSE_4(specialMessage, className, functionName, exception) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
}


