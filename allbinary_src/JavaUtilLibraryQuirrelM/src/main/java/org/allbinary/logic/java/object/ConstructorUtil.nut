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

::ConstructorUtil <- class(::JObject) {
    static jclassname = "ConstructorUtil";
    static jpackage = "org.allbinary.logic.java.anyType";
    static jinterfaces = " ";

    function initFields_ConstructorUtil() {
    }
    

    function jinit_ConstructorUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ConstructorUtil();
        return this;
    }
    

    function viewAll_2(myClass, lineBreak) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        local constructor_ = myClass.getConstructors_0();
        stringBuffer.append_1("Constructors: ");
        stringBuffer.append_1(lineBreak);
        for (local index = 0; (index < constructor_.len()); index++) {
            stringBuffer.append_1(::ConstructorUtil.view_2(constructor_[index], lineBreak));
        }
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function view_2(constructor_, lineBreak) {
        if ((constructor_ != null)) {
            local commonSeps = ::CommonSeps.getInstance_0();
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1(::jcall(constructor_, "getName_0"));
            local classes = constructor_.getParameterTypes_0();
            for (local index = 0; (index < classes.len()); index++) {
                stringBuffer.append_1(commonSeps.SPACE);
                stringBuffer.append_1(::jcall(classes[index], "getName_0"));
                stringBuffer.append_1(commonSeps.COLON);
                stringBuffer.appendint_1(index);
            }
            stringBuffer.append_1(lineBreak);
            return ::jcall(stringBuffer, "toString_0");
        } else {
            return "Constructor Null";
        }
    }
}


