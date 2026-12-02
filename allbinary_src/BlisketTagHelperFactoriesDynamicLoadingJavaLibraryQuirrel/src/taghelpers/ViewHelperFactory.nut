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

::ViewHelperFactory <- class(::JObject) {
    static jclassname = "ViewHelperFactory";
    static jpackage = "taghelpers";
    static jinterfaces = " TagHelperFactoryInterface ";

    function initFields_ViewHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("ViewHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["ViewHelperFactory.CLASSNAME"] <- null;
            ::jstatic["ViewHelperFactory.CLASSNAME"] <- "taghelpers.ViewHelper";
        }
        return ::jstatic["ViewHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["ViewHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    function staticGet_FACTORYNAME() {
        if (!("ViewHelperFactory.FACTORYNAME" in ::jstatic)) {
            ::jstatic["ViewHelperFactory.FACTORYNAME"] <- null;
            ::jstatic["ViewHelperFactory.FACTORYNAME"] <- "taghelpers.ViewHelperFactory";
        }
        return ::jstatic["ViewHelperFactory.FACTORYNAME"];
    }
    function staticSet_FACTORYNAME(value) {
        ::jstatic["ViewHelperFactory.FACTORYNAME"] <- value;
        return value;
    };
    

    function jinit_ViewHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ViewHelperFactory();
        return this;
    }
    

    function getInstance_2(propertiesHashMap, pageContext) {
        return ::HelperFactory.getInstance_4(::ViewHelperFactory.staticGet_FACTORYNAME(), ::ViewHelperFactory.staticGet_CLASSNAME(), propertiesHashMap, pageContext);
    }
}


