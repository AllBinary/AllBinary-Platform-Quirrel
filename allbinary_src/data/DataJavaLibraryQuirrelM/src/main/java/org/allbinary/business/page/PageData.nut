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
// package org.allbinary.business.page

::PageData <- class(::JObject) {
    static jclassname = "PageData";
    static jpackage = "org.allbinary.business.page";
    static jinterfaces = " ";
    NAME = null;

    function initFields_PageData() {
        this.NAME = "PAGE_NAME";
    }
    function staticGet_instance() {
        if (!("PageData.instance" in ::jstatic)) {
            ::jstatic["PageData.instance"] <- null;
            ::jstatic["PageData.instance"] <- ::PageData().jinit_PageData_0();
        }
        return ::jstatic["PageData.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["PageData.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::PageData.staticGet_instance();
    }
    

    function jinit_PageData_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PageData();
        return this;
    }
}


