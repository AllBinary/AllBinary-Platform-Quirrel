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
// package workflows.template.data

::BasicStoreWorkFlow <- class(::BasicWorkFlow) {
    static jclassname = "BasicStoreWorkFlow";
    static jpackage = "workflows.template.data";
    static jinterfaces = " StoreWorkFlowInterface ";

    function initFields_BasicStoreWorkFlow() {
    }
    

    function jinit_BasicStoreWorkFlow_2(propertiesHashMap, pageContext) {
        ::BasicWorkFlow.jinit_BasicWorkFlow_2.call(this, propertiesHashMap, pageContext);
        this.initFields_BasicStoreWorkFlow();
        return this;
    }
    

    function getStoreName_0() {
        return this.getPropertiesHashMap_0().get_1(::StoreFrontData.getInstance_0().NAME);
    }
}


