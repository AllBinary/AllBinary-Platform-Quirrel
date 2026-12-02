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

::InterfaceUtil <- class(::JObject) {
    static jclassname = "InterfaceUtil";
    static jpackage = "org.allbinary.logic.java.anyType";
    static jinterfaces = " ";

    function initFields_InterfaceUtil() {
    }
    

    function jinit_InterfaceUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InterfaceUtil();
        return this;
    }
    

    function viewAll_2(myClass, lineBreak) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        local interfaces = myClass.getInterfaces_0();
        stringBuffer.append_1(lineBreak);
        stringBuffer.append_1("Interfaces: ");
        stringBuffer.append_1(lineBreak);
        for (local index = 0; (index < interfaces.len()); index++) {
            stringBuffer.append_1("Interface: ");
            stringBuffer.append_1(::jcall(interfaces[index], "getName_0"));
            stringBuffer.append_1(lineBreak);
        }
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function getClass_2(interfaceName, interfaces) {
        if ((((interfaceName != null) && (interfaces != null)) && (interfaces.len() > 0))) {
            for (local index = 0; (index < interfaces.len()); index++) {
                if ((::jcall(::jcall(interfaces[index], "getName_0"), "indexOf_1", interfaceName) >= 0)) {
                    return interfaces[index];
                }
            }
        }
        return null;
    }
    

    // jquirrel overload: Class Any
    function isImplemented_2_jo1(clazz, anyType) {
        local classes = ::jgetclass(anyType).getInterfaces_0();
        for (local index = 0; (index < classes.len()); index++) {
            if ((::jcall(::jcall(clazz, "getName_0"), "compareTo_1", ::jcall(classes[index], "getName_0")) == 0)) {
                return true;
            }
        }
        return false;
    }
    

    // jquirrel overload: String Any
    function isImplemented_2_jo2(className, anyType) {
        local classes = ::jgetclass(anyType).getInterfaces_0();
        for (local index = 0; (index < classes.len()); index++) {
            if ((::jcall(::jcall(classes[index], "getName_0"), "indexOf_1", className) == 0)) {
                return true;
            }
        }
        return false;
    }

    // Quirrel: Java overloads of isImplemented_2 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function isImplemented_2(jarg0, jarg1) {
        if (::jquirreloverload([jarg0, jarg1], "Class Any")) return this.isImplemented_2_jo1(jarg0, jarg1);
        return this.isImplemented_2_jo2(jarg0, jarg1);
    }
    

    function isImplementedView_2(clazz, anyType) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        local classes = ::jgetclass(anyType).getInterfaces_0();
        stringBuffer.append_1("isImplementedView: \n");
        for (local index = 0; (index < classes.len()); index++) {
            stringBuffer.append_1(::jcall(clazz, "getName_0"));
            stringBuffer.append_1(" should be = ");
            stringBuffer.append_1(::jcall(classes[index], "getName_0"));
            stringBuffer.append_1(::jcall(classes[index], "getName_0"));
            stringBuffer.append_1(::CommonSeps.getInstance_0().NEW_LINE);
        }
        return ::jcall(stringBuffer, "toString_0");
    }
}


