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
// package taghelpers

::ValidatedViewHelperFactory <- class(::JObject) {
    static jclassname = "ValidatedViewHelperFactory";
    static jpackage = "taghelpers";
    static jinterfaces = " TagHelperFactoryInterface ";

    function initFields_ValidatedViewHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("ValidatedViewHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["ValidatedViewHelperFactory.CLASSNAME"] <- null;
            ::jstatic["ValidatedViewHelperFactory.CLASSNAME"] <- "taghelpers.ValidationViewHelper";
        }
        return ::jstatic["ValidatedViewHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["ValidatedViewHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    function staticGet_FACTORYNAME() {
        if (!("ValidatedViewHelperFactory.FACTORYNAME" in ::jstatic)) {
            ::jstatic["ValidatedViewHelperFactory.FACTORYNAME"] <- null;
            ::jstatic["ValidatedViewHelperFactory.FACTORYNAME"] <- "taghelpers.ValidationViewHelperFactory";
        }
        return ::jstatic["ValidatedViewHelperFactory.FACTORYNAME"];
    }
    function staticSet_FACTORYNAME(value) {
        ::jstatic["ValidatedViewHelperFactory.FACTORYNAME"] <- value;
        return value;
    };
    

    function jinit_ValidatedViewHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ValidatedViewHelperFactory();
        return this;
    }
    

    function getInstance_2(hashMap, pageContext) {
        return ::HelperFactory.getInstance_4(::ValidatedViewHelperFactory.staticGet_FACTORYNAME(), ::ValidatedViewHelperFactory.staticGet_CLASSNAME(), hashMap, pageContext);
    }
}


