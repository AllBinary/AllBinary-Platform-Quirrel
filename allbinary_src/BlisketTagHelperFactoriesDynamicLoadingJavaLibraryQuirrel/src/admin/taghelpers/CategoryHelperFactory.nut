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

::CategoryHelperFactory <- class(::JObject) {
    static jclassname = "CategoryHelperFactory";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " TagHelperFactoryInterface ";

    function initFields_CategoryHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("CategoryHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["CategoryHelperFactory.CLASSNAME"] <- null;
            ::jstatic["CategoryHelperFactory.CLASSNAME"] <- "admin.taghelpers.CategoryHelper";
        }
        return ::jstatic["CategoryHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["CategoryHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    function staticGet_FACTORYNAME() {
        if (!("CategoryHelperFactory.FACTORYNAME" in ::jstatic)) {
            ::jstatic["CategoryHelperFactory.FACTORYNAME"] <- null;
            ::jstatic["CategoryHelperFactory.FACTORYNAME"] <- "CategoryHelperFactory";
        }
        return ::jstatic["CategoryHelperFactory.FACTORYNAME"];
    }
    function staticSet_FACTORYNAME(value) {
        ::jstatic["CategoryHelperFactory.FACTORYNAME"] <- value;
        return value;
    };
    

    function jinit_CategoryHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CategoryHelperFactory();
        return this;
    }
    

    function getInstance_2(hashMap, pageContext) {
        return ::HelperFactory.getInstance_4(::CategoryHelperFactory.staticGet_FACTORYNAME(), ::CategoryHelperFactory.staticGet_CLASSNAME(), hashMap, pageContext);
    }
}


