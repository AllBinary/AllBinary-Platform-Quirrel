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
// package org.allbinary.business.quoterequest

::QuoteRequestData <- class(::JObject) {
    static jclassname = "QuoteRequestData";
    static jpackage = "org.allbinary.business.quoterequest";
    static jinterfaces = " ";
    static jclinitstate = [0, "QuoteRequestData"];
    ID = null;
    PROJECT_INFO = null;
    CUSTOMER_COMMENTS = null;
    BUDGET = null;
    TIMEFRAME = null;
    COMMENTS = null;

    function initFields_QuoteRequestData() {
        this.ID = "QUOTEREQUEST_ID";
        this.PROJECT_INFO = "QUOTEREQUEST_PROJECT_INFO";
        this.CUSTOMER_COMMENTS = "QUOTEREQUEST_CUSTOMER_COMMENTS";
        this.BUDGET = "QUOTEREQUEST_BUDGET";
        this.TIMEFRAME = "QUOTEREQUEST_TIMEFRAME";
        this.COMMENTS = "QUOTEREQUEST_COMMENTS";
    }
    function staticGet_instance() {
        if (::QuoteRequestData.jclinitstate[0] != 3) {
            ::jclinit(::QuoteRequestData);
            if (!("QuoteRequestData.instance" in ::jstatic)) {
                ::jstatic["QuoteRequestData.instance"] <- null;
                ::jstatic["QuoteRequestData.instance"] <- ::QuoteRequestData().jinit_QuoteRequestData_0();
            }
        }
        return ::jstatic["QuoteRequestData.instance"];
    }
    function staticSet_instance(value) {
        if (::QuoteRequestData.jclinitstate[0] != 3) ::jclinit(::QuoteRequestData);
        ::jstatic["QuoteRequestData.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::QuoteRequestData, ["instance"]);
    }
    

    function getInstance_0() {
        return ::QuoteRequestData.staticGet_instance();
    }
    

    function jinit_QuoteRequestData_0() {
        if (::QuoteRequestData.jclinitstate[0] != 3) ::jclinit(::QuoteRequestData);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_QuoteRequestData();
        return this;
    }
}


