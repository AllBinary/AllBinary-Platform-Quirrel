/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2002 AllBinary 
 *  
 * By agreeing to this license you and any business entity you represent are 
 * legally bound to the AllBinary Open License Version 1 legal agreement. 
 *  
 * You may obtain the AllBinary Open License Version 1 legal agreement from 
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
 *  
 * Created By: Travis Berthelot  
 */
// Generated Code Do Not Modify
// package org.allbinary.game.layer.capital.event

::CapitalEvent <- class(::AllBinaryEventObject) {
    static jclassname = "CapitalEvent";
    static jpackage = "org.allbinary.game.layer.capital.event";
    static jinterfaces = " ";
    value = 0;

    function initFields_CapitalEvent() {
        this.value = 0;
    }
    

    function jinit_CapitalEvent_1(anyType) {
        ::AllBinaryEventObject.jinit_AllBinaryEventObject_1.call(this, anyType);
        this.initFields_CapitalEvent();
        return this;
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1("CapitalEvent: Value: \n");
        stringBuffer.appendint_1(this.getValue_0());
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function getValue_0() {
        return this.value;
    }
    

    function setValue_1(value) {
        this.value = value;
    }
}


