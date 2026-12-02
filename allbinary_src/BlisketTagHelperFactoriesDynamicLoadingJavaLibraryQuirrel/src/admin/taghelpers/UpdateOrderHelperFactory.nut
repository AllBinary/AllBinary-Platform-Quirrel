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

::UpdateOrderHelperFactory <- class(::JObject) {
    static jclassname = "UpdateOrderHelperFactory";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " TagHelperFactoryInterface ";

    function initFields_UpdateOrderHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("UpdateOrderHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["UpdateOrderHelperFactory.CLASSNAME"] <- null;
            ::jstatic["UpdateOrderHelperFactory.CLASSNAME"] <- "admin.taghelpers.UpdateOrderHelper";
        }
        return ::jstatic["UpdateOrderHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["UpdateOrderHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    function staticGet_FACTORYNAME() {
        if (!("UpdateOrderHelperFactory.FACTORYNAME" in ::jstatic)) {
            ::jstatic["UpdateOrderHelperFactory.FACTORYNAME"] <- null;
            ::jstatic["UpdateOrderHelperFactory.FACTORYNAME"] <- "UpdateOrderHelperFactory";
        }
        return ::jstatic["UpdateOrderHelperFactory.FACTORYNAME"];
    }
    function staticSet_FACTORYNAME(value) {
        ::jstatic["UpdateOrderHelperFactory.FACTORYNAME"] <- value;
        return value;
    };
    

    function jinit_UpdateOrderHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_UpdateOrderHelperFactory();
        return this;
    }
    

    function getInstance_2(hashMap, pageContext) {
        return ::HelperFactory.getInstance_4(::UpdateOrderHelperFactory.staticGet_FACTORYNAME(), ::UpdateOrderHelperFactory.staticGet_CLASSNAME(), hashMap, pageContext);
    }
}


