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

::DownloadItemsHelperFactory <- class(::JObject) {
    static jclassname = "DownloadItemsHelperFactory";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " TagHelperFactoryInterface ";

    function initFields_DownloadItemsHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("DownloadItemsHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["DownloadItemsHelperFactory.CLASSNAME"] <- null;
            ::jstatic["DownloadItemsHelperFactory.CLASSNAME"] <- "admin.taghelpers.DownloadItemsHelper";
        }
        return ::jstatic["DownloadItemsHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["DownloadItemsHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    function staticGet_FACTORYNAME() {
        if (!("DownloadItemsHelperFactory.FACTORYNAME" in ::jstatic)) {
            ::jstatic["DownloadItemsHelperFactory.FACTORYNAME"] <- null;
            ::jstatic["DownloadItemsHelperFactory.FACTORYNAME"] <- "DownloadItemsHelperFactory";
        }
        return ::jstatic["DownloadItemsHelperFactory.FACTORYNAME"];
    }
    function staticSet_FACTORYNAME(value) {
        ::jstatic["DownloadItemsHelperFactory.FACTORYNAME"] <- value;
        return value;
    };
    

    function jinit_DownloadItemsHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_DownloadItemsHelperFactory();
        return this;
    }
    

    function getInstance_2(hashMap, pageContext) {
        return ::HelperFactory.getInstance_4(::DownloadItemsHelperFactory.staticGet_FACTORYNAME(), ::DownloadItemsHelperFactory.staticGet_CLASSNAME(), hashMap, pageContext);
    }
}


