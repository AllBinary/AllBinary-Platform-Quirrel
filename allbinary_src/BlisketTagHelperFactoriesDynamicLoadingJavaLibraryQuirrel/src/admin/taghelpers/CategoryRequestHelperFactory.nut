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

::CategoryRequestHelperFactory <- class(::JObject) {
    static jclassname = "CategoryRequestHelperFactory";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " TagHelperFactoryInterface ";

    function initFields_CategoryRequestHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("CategoryRequestHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["CategoryRequestHelperFactory.CLASSNAME"] <- null;
            ::jstatic["CategoryRequestHelperFactory.CLASSNAME"] <- "admin.taghelpers.CategoryRequestHelper";
        }
        return ::jstatic["CategoryRequestHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["CategoryRequestHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    function staticGet_FACTORYNAME() {
        if (!("CategoryRequestHelperFactory.FACTORYNAME" in ::jstatic)) {
            ::jstatic["CategoryRequestHelperFactory.FACTORYNAME"] <- null;
            ::jstatic["CategoryRequestHelperFactory.FACTORYNAME"] <- "CategoryRequestHelperFactory";
        }
        return ::jstatic["CategoryRequestHelperFactory.FACTORYNAME"];
    }
    function staticSet_FACTORYNAME(value) {
        ::jstatic["CategoryRequestHelperFactory.FACTORYNAME"] <- value;
        return value;
    };
    

    function jinit_CategoryRequestHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CategoryRequestHelperFactory();
        return this;
    }
    

    function getInstance_2(hashMap, pageContext) {
        return ::HelperFactory.getInstance_4(::CategoryRequestHelperFactory.staticGet_FACTORYNAME(), ::CategoryRequestHelperFactory.staticGet_CLASSNAME(), hashMap, pageContext);
    }
}


