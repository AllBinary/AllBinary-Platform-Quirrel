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
// package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.echo.response

::EchoResponseTypeTwoData <- class(::JObject) {
    static jclassname = "EchoResponseTypeTwoData";
    static jpackage = "org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.echo.response";
    static jinterfaces = " ";

    function initFields_EchoResponseTypeTwoData() {
    }
    function staticGet_NAME() {
        if (!("EchoResponseTypeTwoData.NAME" in ::jstatic)) {
            ::jstatic["EchoResponseTypeTwoData.NAME"] <- null;
            ::jstatic["EchoResponseTypeTwoData.NAME"] <- "ECHOTYPE2";
        }
        return ::jstatic["EchoResponseTypeTwoData.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["EchoResponseTypeTwoData.NAME"] <- value;
        return value;
    };
    

    function jinit_EchoResponseTypeTwoData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_EchoResponseTypeTwoData();
        return this;
    }
}


