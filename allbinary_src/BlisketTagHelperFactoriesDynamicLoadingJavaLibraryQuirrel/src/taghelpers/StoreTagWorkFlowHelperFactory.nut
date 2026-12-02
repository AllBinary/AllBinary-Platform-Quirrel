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

::StoreTagWorkFlowHelperFactory <- class(::JObject) {
    static jclassname = "StoreTagWorkFlowHelperFactory";
    static jpackage = "taghelpers";
    static jinterfaces = " TagHelperFactoryInterface ";

    function initFields_StoreTagWorkFlowHelperFactory() {
    }
    function staticGet_CLASSNAME() {
        if (!("StoreTagWorkFlowHelperFactory.CLASSNAME" in ::jstatic)) {
            ::jstatic["StoreTagWorkFlowHelperFactory.CLASSNAME"] <- null;
            ::jstatic["StoreTagWorkFlowHelperFactory.CLASSNAME"] <- "taghelpers.StoreTagWorkFlowHelper";
        }
        return ::jstatic["StoreTagWorkFlowHelperFactory.CLASSNAME"];
    }
    function staticSet_CLASSNAME(value) {
        ::jstatic["StoreTagWorkFlowHelperFactory.CLASSNAME"] <- value;
        return value;
    };
    function staticGet_FACTORYNAME() {
        if (!("StoreTagWorkFlowHelperFactory.FACTORYNAME" in ::jstatic)) {
            ::jstatic["StoreTagWorkFlowHelperFactory.FACTORYNAME"] <- null;
            ::jstatic["StoreTagWorkFlowHelperFactory.FACTORYNAME"] <- "taghelpers.StoreTagWorkFlowHelperFactory";
        }
        return ::jstatic["StoreTagWorkFlowHelperFactory.FACTORYNAME"];
    }
    function staticSet_FACTORYNAME(value) {
        ::jstatic["StoreTagWorkFlowHelperFactory.FACTORYNAME"] <- value;
        return value;
    };
    

    function jinit_StoreTagWorkFlowHelperFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_StoreTagWorkFlowHelperFactory();
        return this;
    }
    

    function getInstance_2(propertiesHashMap, pageContext) {
        return ::HelperFactory.getInstance_4(::StoreTagWorkFlowHelperFactory.staticGet_FACTORYNAME(), ::StoreTagWorkFlowHelperFactory.staticGet_CLASSNAME(), propertiesHashMap, pageContext);
    }
}


