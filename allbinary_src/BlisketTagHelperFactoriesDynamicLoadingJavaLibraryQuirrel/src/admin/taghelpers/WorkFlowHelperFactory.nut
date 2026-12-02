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

::WorkFlowHelperFactory <- class(::JObject) {
    static jclassname = "WorkFlowHelperFactory";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " TagHelperFactoryInterface ";

    function initFields_WorkFlowHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("WorkFlowHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["WorkFlowHelperFactory.CLASSNAME"] <- null;
            ::jstatic["WorkFlowHelperFactory.CLASSNAME"] <- "admin.taghelpers.WorkFlowHelper";
        }
        return ::jstatic["WorkFlowHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["WorkFlowHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    function staticGet_FACTORYNAME() {
        if (!("WorkFlowHelperFactory.FACTORYNAME" in ::jstatic)) {
            ::jstatic["WorkFlowHelperFactory.FACTORYNAME"] <- null;
            ::jstatic["WorkFlowHelperFactory.FACTORYNAME"] <- "WorkFlowHelperFactory";
        }
        return ::jstatic["WorkFlowHelperFactory.FACTORYNAME"];
    }
    function staticSet_FACTORYNAME(value) {
        ::jstatic["WorkFlowHelperFactory.FACTORYNAME"] <- value;
        return value;
    };
    

    function jinit_WorkFlowHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_WorkFlowHelperFactory();
        return this;
    }
    

    function getInstance_2(hashMap, pageContext) {
        return ::HelperFactory.getInstance_4(::WorkFlowHelperFactory.staticGet_FACTORYNAME(), ::WorkFlowHelperFactory.staticGet_CLASSNAME(), hashMap, pageContext);
    }
}


