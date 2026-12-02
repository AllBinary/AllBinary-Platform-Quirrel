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
// package org.allbinary.business.context.modules.storefront

::StoreFrontsData <- class(::JObject) {
    static jclassname = "StoreFrontsData";
    static jpackage = "org.allbinary.business.context.modules.storefront";
    static jinterfaces = " ";
    TYPE = null;
    RETAIL = null;
    SUBSCRIPTION = null;
    AUCTION = null;
    NEWS = null;
    BLOG = null;
    FORUM = null;

    function initFields_StoreFrontsData() {
        this.TYPE = "STOREFRONTS_TYPE";
        this.RETAIL = "STOREFRONTS_RETAIL";
        this.SUBSCRIPTION = "STOREFRONTS_SUBSCRIPTION";
        this.AUCTION = "STOREFRONTS_AUCTION";
        this.NEWS = "STOREFRONTS_NEWS";
        this.BLOG = "STOREFRONTS_BLOG";
        this.FORUM = "STOREFRONTS_FORUM";
    }

    function jinit_StoreFrontsData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_StoreFrontsData();
        return this;
    }
    function staticGet_instance() {
        if (!("StoreFrontsData.instance" in ::jstatic)) {
            ::jstatic["StoreFrontsData.instance"] <- null;
            ::jstatic["StoreFrontsData.instance"] <- ::StoreFrontsData().jinit_StoreFrontsData_0();
        }
        return ::jstatic["StoreFrontsData.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["StoreFrontsData.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::StoreFrontsData.staticGet_instance();
    }
}


