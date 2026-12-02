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
// package org.allbinary.logic.java.anyType

::ParamsUtil <- class(::JObject) {
    static jclassname = "ParamsUtil";
    static jpackage = "org.allbinary.logic.java.anyType";
    static jinterfaces = " ";

    function initFields_ParamsUtil() {
    }
    

    function jinit_ParamsUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ParamsUtil();
        return this;
    }
    

    function viewParams_1(params) {
        if ((params != null)) {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            for (local index = 0; (index < params.len()); index++) {
                stringBuffer.append_1(" ");
                stringBuffer.append_1(::jcall(params[index], "getName_0"));
            }
            return ::jcall(stringBuffer, "toString_0");
        } else {
            return "Params Null";
        }
    }
}


