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

::LogHelperFactory <- class(::JObject) {
    static jclassname = "LogHelperFactory";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " TagHelperFactoryInterface ";

    function initFields_LogHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("LogHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["LogHelperFactory.CLASSNAME"] <- null;
            ::jstatic["LogHelperFactory.CLASSNAME"] <- "admin.taghelpers.LogHelper";
        }
        return ::jstatic["LogHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["LogHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    function staticGet_FACTORYNAME() {
        if (!("LogHelperFactory.FACTORYNAME" in ::jstatic)) {
            ::jstatic["LogHelperFactory.FACTORYNAME"] <- null;
            ::jstatic["LogHelperFactory.FACTORYNAME"] <- "LogelperFactory";
        }
        return ::jstatic["LogHelperFactory.FACTORYNAME"];
    }
    function staticSet_FACTORYNAME(value) {
        ::jstatic["LogHelperFactory.FACTORYNAME"] <- value;
        return value;
    };
    

    function jinit_LogHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LogHelperFactory();
        return this;
    }
    

    function getInstance_2(hashMap, pageContext) {
        return ::HelperFactory.getInstance_4(::LogHelperFactory.staticGet_FACTORYNAME(), ::LogHelperFactory.staticGet_CLASSNAME(), hashMap, pageContext);
    }
}


