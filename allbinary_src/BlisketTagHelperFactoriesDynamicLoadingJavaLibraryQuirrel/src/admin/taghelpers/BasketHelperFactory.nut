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

::BasketHelperFactory <- class(::JObject) {
    static jclassname = "BasketHelperFactory";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " TagHelperFactoryInterface ";

    function initFields_BasketHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("BasketHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["BasketHelperFactory.CLASSNAME"] <- null;
            ::jstatic["BasketHelperFactory.CLASSNAME"] <- "admin.taghelpers.BasketHelper";
        }
        return ::jstatic["BasketHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["BasketHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    function staticGet_FACTORYNAME() {
        if (!("BasketHelperFactory.FACTORYNAME" in ::jstatic)) {
            ::jstatic["BasketHelperFactory.FACTORYNAME"] <- null;
            ::jstatic["BasketHelperFactory.FACTORYNAME"] <- "BasketHelperFactory";
        }
        return ::jstatic["BasketHelperFactory.FACTORYNAME"];
    }
    function staticSet_FACTORYNAME(value) {
        ::jstatic["BasketHelperFactory.FACTORYNAME"] <- value;
        return value;
    };
    

    function jinit_BasketHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasketHelperFactory();
        return this;
    }
    

    function getInstance_2(hashMap, pageContext) {
        return ::HelperFactory.getInstance_4(::BasketHelperFactory.staticGet_FACTORYNAME(), ::BasketHelperFactory.staticGet_CLASSNAME(), hashMap, pageContext);
    }
}


