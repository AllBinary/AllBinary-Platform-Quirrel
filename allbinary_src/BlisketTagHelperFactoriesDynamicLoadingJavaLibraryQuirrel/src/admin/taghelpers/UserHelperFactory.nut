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

::UserHelperFactory <- class(::JObject) {
    static jclassname = "UserHelperFactory";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " TagHelperFactoryInterface ";

    function initFields_UserHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("UserHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["UserHelperFactory.CLASSNAME"] <- null;
            ::jstatic["UserHelperFactory.CLASSNAME"] <- "admin.taghelpers.UserHelper";
        }
        return ::jstatic["UserHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["UserHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    function staticGet_FACTORYNAME() {
        if (!("UserHelperFactory.FACTORYNAME" in ::jstatic)) {
            ::jstatic["UserHelperFactory.FACTORYNAME"] <- null;
            ::jstatic["UserHelperFactory.FACTORYNAME"] <- "UserHelperFactory";
        }
        return ::jstatic["UserHelperFactory.FACTORYNAME"];
    }
    function staticSet_FACTORYNAME(value) {
        ::jstatic["UserHelperFactory.FACTORYNAME"] <- value;
        return value;
    };
    

    function jinit_UserHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_UserHelperFactory();
        return this;
    }
    

    function getInstance_2(hashMap, pageContext) {
        return ::HelperFactory.getInstance_4(::UserHelperFactory.staticGet_FACTORYNAME(), ::UserHelperFactory.staticGet_CLASSNAME(), hashMap, pageContext);
    }
}


