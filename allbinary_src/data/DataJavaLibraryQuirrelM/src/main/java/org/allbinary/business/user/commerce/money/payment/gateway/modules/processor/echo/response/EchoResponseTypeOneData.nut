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

::EchoResponseTypeOneData <- class(::JObject) {
    static jclassname = "EchoResponseTypeOneData";
    static jpackage = "org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.echo.response";
    static jinterfaces = " ";

    function initFields_EchoResponseTypeOneData() {
    }
    function staticGet_NAME() {
        if (!("EchoResponseTypeOneData.NAME" in ::jstatic)) {
            ::jstatic["EchoResponseTypeOneData.NAME"] <- null;
            ::jstatic["EchoResponseTypeOneData.NAME"] <- "ECHOTYPE1";
        }
        return ::jstatic["EchoResponseTypeOneData.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["EchoResponseTypeOneData.NAME"] <- value;
        return value;
    };
    

    function jinit_EchoResponseTypeOneData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_EchoResponseTypeOneData();
        return this;
    }
}


