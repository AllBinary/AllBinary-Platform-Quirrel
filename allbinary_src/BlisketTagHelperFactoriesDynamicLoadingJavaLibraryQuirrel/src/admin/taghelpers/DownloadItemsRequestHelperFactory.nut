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
// package admin.taghelpers

::DownloadItemsRequestHelperFactory <- class(::JObject) {
    static jclassname = "DownloadItemsRequestHelperFactory";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " TagHelperFactoryInterface ";

    function initFields_DownloadItemsRequestHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("DownloadItemsRequestHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["DownloadItemsRequestHelperFactory.CLASSNAME"] <- null;
            ::jstatic["DownloadItemsRequestHelperFactory.CLASSNAME"] <- "admin.taghelpers.DownloadItemsRequestHelper";
        }
        return ::jstatic["DownloadItemsRequestHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["DownloadItemsRequestHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    function staticGet_FACTORYNAME() {
        if (!("DownloadItemsRequestHelperFactory.FACTORYNAME" in ::jstatic)) {
            ::jstatic["DownloadItemsRequestHelperFactory.FACTORYNAME"] <- null;
            ::jstatic["DownloadItemsRequestHelperFactory.FACTORYNAME"] <- "DownloadItemsRequestHelperFactory";
        }
        return ::jstatic["DownloadItemsRequestHelperFactory.FACTORYNAME"];
    }
    function staticSet_FACTORYNAME(value) {
        ::jstatic["DownloadItemsRequestHelperFactory.FACTORYNAME"] <- value;
        return value;
    };
    

    function jinit_DownloadItemsRequestHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_DownloadItemsRequestHelperFactory();
        return this;
    }
    

    function getInstance_2(hashMap, pageContext) {
        return ::HelperFactory.getInstance_4(::DownloadItemsRequestHelperFactory.staticGet_FACTORYNAME(), ::DownloadItemsRequestHelperFactory.staticGet_CLASSNAME(), hashMap, pageContext);
    }
}


