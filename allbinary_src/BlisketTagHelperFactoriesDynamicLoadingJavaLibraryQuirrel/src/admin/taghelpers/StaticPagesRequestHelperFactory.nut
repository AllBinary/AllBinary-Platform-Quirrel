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

::StaticPagesRequestHelperFactory <- class(::JObject) {
    static jclassname = "StaticPagesRequestHelperFactory";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " TagHelperFactoryInterface ";

    function initFields_StaticPagesRequestHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("StaticPagesRequestHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["StaticPagesRequestHelperFactory.CLASSNAME"] <- null;
            ::jstatic["StaticPagesRequestHelperFactory.CLASSNAME"] <- "admin.taghelpers.StaticPagesRequestHelper";
        }
        return ::jstatic["StaticPagesRequestHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["StaticPagesRequestHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    function staticGet_FACTORYNAME() {
        if (!("StaticPagesRequestHelperFactory.FACTORYNAME" in ::jstatic)) {
            ::jstatic["StaticPagesRequestHelperFactory.FACTORYNAME"] <- null;
            ::jstatic["StaticPagesRequestHelperFactory.FACTORYNAME"] <- "StaticPagesRequestHelperFactory";
        }
        return ::jstatic["StaticPagesRequestHelperFactory.FACTORYNAME"];
    }
    function staticSet_FACTORYNAME(value) {
        ::jstatic["StaticPagesRequestHelperFactory.FACTORYNAME"] <- value;
        return value;
    };
    

    function jinit_StaticPagesRequestHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_StaticPagesRequestHelperFactory();
        return this;
    }
    

    function getInstance_2(hashMap, pageContext) {
        return ::HelperFactory.getInstance_4(::StaticPagesRequestHelperFactory.staticGet_FACTORYNAME(), ::StaticPagesRequestHelperFactory.staticGet_CLASSNAME(), hashMap, pageContext);
    }
}


