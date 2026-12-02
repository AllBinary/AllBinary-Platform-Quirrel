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

::StaticPagesHelperFactory <- class(::JObject) {
    static jclassname = "StaticPagesHelperFactory";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " TagHelperFactoryInterface ";

    function initFields_StaticPagesHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("StaticPagesHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["StaticPagesHelperFactory.CLASSNAME"] <- null;
            ::jstatic["StaticPagesHelperFactory.CLASSNAME"] <- "admin.taghelpers.StaticPagesHelper";
        }
        return ::jstatic["StaticPagesHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["StaticPagesHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    function staticGet_FACTORYNAME() {
        if (!("StaticPagesHelperFactory.FACTORYNAME" in ::jstatic)) {
            ::jstatic["StaticPagesHelperFactory.FACTORYNAME"] <- null;
            ::jstatic["StaticPagesHelperFactory.FACTORYNAME"] <- "StaticPagesHelperFactory";
        }
        return ::jstatic["StaticPagesHelperFactory.FACTORYNAME"];
    }
    function staticSet_FACTORYNAME(value) {
        ::jstatic["StaticPagesHelperFactory.FACTORYNAME"] <- value;
        return value;
    };
    

    function jinit_StaticPagesHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_StaticPagesHelperFactory();
        return this;
    }
    

    function getInstance_2(hashMap, pageContext) {
        return ::HelperFactory.getInstance_4(::StaticPagesHelperFactory.staticGet_FACTORYNAME(), ::StaticPagesHelperFactory.staticGet_CLASSNAME(), hashMap, pageContext);
    }
}


