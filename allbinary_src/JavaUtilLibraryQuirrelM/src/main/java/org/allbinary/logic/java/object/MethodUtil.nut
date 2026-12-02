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

::MethodUtil <- class(::JObject) {
    static jclassname = "MethodUtil";
    static jpackage = "org.allbinary.logic.java.anyType";
    static jinterfaces = " ";

    function initFields_MethodUtil() {
    }
    

    function jinit_MethodUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MethodUtil();
        return this;
    }
    

    function viewAll_2(myClass, lineBreak) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        local method = myClass.getMethods_0();
        stringBuffer.append_1("Methods: ");
        stringBuffer.append_1(lineBreak);
        for (local index = 0; (index < method.len()); index++) {
            stringBuffer.append_1(::jcall(method[index].getReturnType_0(), "getName_0"));
            stringBuffer.append_1(" ");
            stringBuffer.append_1(::jcall(method[index], "getName_0"));
            stringBuffer.append_1("(");
            ::ParamsUtil.viewParams_1(method[index].getParameterTypes_0());
            stringBuffer.append_1(")");
            stringBuffer.append_1(lineBreak);
        }
        return ::jcall(stringBuffer, "toString_0");
    }
}


