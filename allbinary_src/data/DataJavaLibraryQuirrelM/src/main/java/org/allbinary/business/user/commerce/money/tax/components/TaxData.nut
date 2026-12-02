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
// package org.allbinary.business.user.commerce.money.tax.components

::TaxData <- class(::JObject) {
    static jclassname = "TaxData";
    static jpackage = "org.allbinary.business.user.commerce.money.tax.components";
    static jinterfaces = " ";

    function initFields_TaxData() {
    }
    function staticGet_NAME() {
        if (!("TaxData.NAME" in ::jstatic)) {
            ::jstatic["TaxData.NAME"] <- null;
            ::jstatic["TaxData.NAME"] <- "TAX_NAME";
        }
        return ::jstatic["TaxData.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["TaxData.NAME"] <- value;
        return value;
    };
    function staticGet_RATE() {
        if (!("TaxData.RATE" in ::jstatic)) {
            ::jstatic["TaxData.RATE"] <- null;
            ::jstatic["TaxData.RATE"] <- "TAX_RATE";
        }
        return ::jstatic["TaxData.RATE"];
    }
    function staticSet_RATE(value) {
        ::jstatic["TaxData.RATE"] <- value;
        return value;
    };
    

    function jinit_TaxData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TaxData();
        return this;
    }
}


