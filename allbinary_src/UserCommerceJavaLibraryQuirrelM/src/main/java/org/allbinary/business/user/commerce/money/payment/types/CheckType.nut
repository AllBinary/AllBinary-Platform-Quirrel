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

::CheckType <- class(::JObject) {
    static jclassname = "CheckType";
    static jpackage = "org.allbinary.business.user.commerce.money.payment.types";
    static jinterfaces = " ";
    types = null;

    function initFields_CheckType() {
        this.types = ["Check", "Money Order", "Cashiers Check"];
    }
    

    function jinit_CheckType_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CheckType();
        return this;
    }
}


