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

::EchoResponseTypeThreeData <- class(::JObject) {
    static jclassname = "EchoResponseTypeThreeData";
    static jpackage = "org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.echo.response";
    static jinterfaces = " ";

    function initFields_EchoResponseTypeThreeData() {
    }
    function staticGet_NAME() {
        if (!("EchoResponseTypeThreeData.NAME" in ::jstatic)) {
            ::jstatic["EchoResponseTypeThreeData.NAME"] <- null;
            ::jstatic["EchoResponseTypeThreeData.NAME"] <- "ECHOTYPE3";
        }
        return ::jstatic["EchoResponseTypeThreeData.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["EchoResponseTypeThreeData.NAME"] <- value;
        return value;
    };
    

    function jinit_EchoResponseTypeThreeData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_EchoResponseTypeThreeData();
        return this;
    }
}


