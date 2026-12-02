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
// package org.allbinary.logic.java.array

::IntArrayUtil <- class(::JObject) {
    static jclassname = "IntArrayUtil";
    static jpackage = "org.allbinary.logic.java.array";
    static jinterfaces = " ";

    function initFields_IntArrayUtil() {
    }
    

    function jinit_IntArrayUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_IntArrayUtil();
        return this;
    }
    

    // jquirrel overload: []
    function toString_1_jo1(array_) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        for (local index = 0; (index < array_.len()); index++) {
            stringBuffer.appendint_1(array_[index]);
            if ((index < array_.len())) {
                stringBuffer.append_1(", ");
            }
        }
        return ::jcall(stringBuffer, "toString_0");
    }
    

    // jquirrel overload: []
    function toString_1_jo2(array_) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        for (local index = 0; (index < array_.len()); index++) {
            stringBuffer.append_1("{");
            for (local index2 = 0; (index2 < array_[index].len()); index2++) {
                stringBuffer.appendint_1(::jint(array_[index][index2]));
                if ((index2 < ::jint(array_[index].len() - 1))) {
                    stringBuffer.append_1(", ");
                }
            }
            stringBuffer.append_1("}");
            if ((index < ::jint(array_.len() - 1))) {
                stringBuffer.append_1(", \n");
            }
        }
        return ::jcall(stringBuffer, "toString_0");
    }
    

    // jquirrel overload: []
    function toString_1_jo3(array_) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        for (local index = 0; (index < array_.len()); index++) {
            stringBuffer.append_1("{");
            for (local index2 = 0; (index2 < array_[index].len()); index2++) {
                stringBuffer.append_1("{");
                for (local index3 = 0; (index3 < array_[index][index2].len()); index3++) {
                    stringBuffer.appendint_1(::jint(array_[index][index2][index3]));
                    if ((index3 < ::jint(array_[index][index2].len() - 1))) {
                        stringBuffer.append_1(", ");
                    }
                }
                stringBuffer.append_1("}");
                if ((index2 < ::jint(array_[index].len() - 1))) {
                    stringBuffer.append_1(", ");
                }
            }
            stringBuffer.append_1("}");
            if ((index < ::jint(array_.len() - 1))) {
                stringBuffer.append_1(", \n");
            }
        }
        return ::jcall(stringBuffer, "toString_0");
    }

    // Quirrel: Java overloads of toString_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function toString_1(jarg0) {
        if (::jquirreloverload([jarg0], "[]")) return this.toString_1_jo1(jarg0);
        if (::jquirreloverload([jarg0], "[]")) return this.toString_1_jo2(jarg0);
        return this.toString_1_jo3(jarg0);
    }
}


