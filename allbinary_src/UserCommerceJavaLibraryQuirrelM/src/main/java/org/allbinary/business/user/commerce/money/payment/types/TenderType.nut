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
// package org.allbinary.business.user.commerce.money.payment.types

::TenderType <- class(::JObject) {
    static jclassname = "TenderType";
    static jpackage = "org.allbinary.business.user.commerce.money.payment.types";
    static jinterfaces = " ";
    name = null;

    function initFields_TenderType() {
        ;
    }
    

    function jinit_TenderType_1(name) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TenderType();
        this.name = name;
        return this;
    }
    

    function isEqual_1(tenderType) {
        if ((::jcall(this.toString_0(), "compareTo_1", ::jcall(tenderType, "toString_0")) == 0)) {
            return true;
        } else {
            return false;
        }
    }
    

    function toString_0() {
        return this.name;
    }
}


