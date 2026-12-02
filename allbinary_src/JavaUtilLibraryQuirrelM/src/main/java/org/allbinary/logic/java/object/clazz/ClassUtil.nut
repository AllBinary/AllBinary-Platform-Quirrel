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
// package org.allbinary.logic.java.anyType.clazz

::ClassUtil <- class(::JObject) {
    static jclassname = "ClassUtil";
    static jpackage = "org.allbinary.logic.java.anyType.clazz";
    static jinterfaces = " ";

    function initFields_ClassUtil() {
    }
    

    function jinit_ClassUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ClassUtil();
        return this;
    }
    

    // jquirrel overload: Any String
    function viewAll_2_jo1(anyType, lineBreak) {
        if ((anyType != null)) {
            return ::ClassUtil.viewAll_2(::jgetclass(anyType), lineBreak);
        } else {
            return "Object Null";
        }
    }
    

    // jquirrel overload: Class String
    function viewAll_2_jo2(myClass, lineBreak) {
        if ((myClass != null)) {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            local classes = myClass.getClasses_0();
            stringBuffer.append_1(lineBreak);
            stringBuffer.append_1("Class: ");
            stringBuffer.append_1(::jcall(myClass, "getName_0"));
            stringBuffer.append_1(" uses ");
            stringBuffer.appendint_1(classes.len());
            stringBuffer.append_1(" other classes");
            stringBuffer.append_1(lineBreak);
            stringBuffer.append_1(lineBreak);
            stringBuffer.append_1("Classes: ");
            stringBuffer.append_1(lineBreak);
            for (local index = 0; (index < classes.len()); index++) {
                stringBuffer.append_1("Class: ");
                stringBuffer.append_1(::jcall(classes[index], "getName_0"));
                stringBuffer.append_1(lineBreak);
            }
            stringBuffer.append_1(::InterfaceUtil.viewAll_2(myClass, lineBreak));
            stringBuffer.append_1(lineBreak);
            stringBuffer.append_1(::ConstructorUtil.viewAll_2(myClass, lineBreak));
            stringBuffer.append_1(lineBreak);
            stringBuffer.append_1(::MethodUtil.viewAll_2(myClass, lineBreak));
            return ::jcall(stringBuffer, "toString_0");
        } else {
            return "Class Null";
        }
    }

    // Quirrel: Java overloads of viewAll_2 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function viewAll_2(jarg0, jarg1) {
        if (::jquirreloverload([jarg0, jarg1], "Any String")) return this.viewAll_2_jo1(jarg0, jarg1);
        return this.viewAll_2_jo2(jarg0, jarg1);
    }
}


