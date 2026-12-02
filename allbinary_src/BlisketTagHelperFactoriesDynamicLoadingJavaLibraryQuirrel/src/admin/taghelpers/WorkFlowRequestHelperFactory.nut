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

::WorkFlowRequestHelperFactory <- class(::JObject) {
    static jclassname = "WorkFlowRequestHelperFactory";
    static jpackage = "admin.taghelpers";
    static jinterfaces = " TagHelperFactoryInterface ";

    function initFields_WorkFlowRequestHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("WorkFlowRequestHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["WorkFlowRequestHelperFactory.CLASSNAME"] <- null;
            ::jstatic["WorkFlowRequestHelperFactory.CLASSNAME"] <- "admin.taghelpers.WorkFlowHelper";
        }
        return ::jstatic["WorkFlowRequestHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["WorkFlowRequestHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    function staticGet_FACTORYNAME() {
        if (!("WorkFlowRequestHelperFactory.FACTORYNAME" in ::jstatic)) {
            ::jstatic["WorkFlowRequestHelperFactory.FACTORYNAME"] <- null;
            ::jstatic["WorkFlowRequestHelperFactory.FACTORYNAME"] <- "WorkFlowHelperFactory";
        }
        return ::jstatic["WorkFlowRequestHelperFactory.FACTORYNAME"];
    }
    function staticSet_FACTORYNAME(value) {
        ::jstatic["WorkFlowRequestHelperFactory.FACTORYNAME"] <- value;
        return value;
    };
    

    function jinit_WorkFlowRequestHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_WorkFlowRequestHelperFactory();
        return this;
    }
    

    function getInstance_2(hashMap, pageContext) {
        return ::HelperFactory.getInstance_4(::WorkFlowRequestHelperFactory.staticGet_FACTORYNAME(), ::WorkFlowRequestHelperFactory.staticGet_CLASSNAME(), hashMap, pageContext);
    }
}


