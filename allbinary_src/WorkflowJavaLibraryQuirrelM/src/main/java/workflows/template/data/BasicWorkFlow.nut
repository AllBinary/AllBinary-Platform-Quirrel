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

::BasicWorkFlow <- class(::JObject) {
    static jclassname = "BasicWorkFlow";
    static jpackage = "workflows.template.data";
    static jinterfaces = " WorkFlowInterface ";
    logUtil = null;
    commonStrings = null;
    abeClientInformation = null;
    validationDomNodeInterface = null;
    propertiesHashMap = null;
    pageContext = null;

    function initFields_BasicWorkFlow() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.abeClientInformation = ::ServiceClientInformationInterfaceFactory.getInstance_0();
        ;
        ;
        ;
    }
    

    function jinit_BasicWorkFlow_2(propertiesHashMap, pageContext) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicWorkFlow();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().WORKFLOW)) {
            this.logUtil.putF_3(("Properties: " + ::jcall(propertiesHashMap, "toString_0")), this, "BasicWorkFlow()");
        }
        this.propertiesHashMap = propertiesHashMap;
        this.pageContext = pageContext;
        this.validationDomNodeInterface = ::TransformFactory.getInstance_0().getInstance_3(this.abeClientInformation, propertiesHashMap, pageContext);
        return this;
    }
    

    function getName_0() {
        return this.getPropertiesHashMap_0().get_1(::WorkFlowData.getInstance_0().NAME);
    }
    

    function getPropertiesHashMap_0() {
        return this.propertiesHashMap;
    }
    

    function getPageContext_0() {
        return this.pageContext;
    }
    

    function process_0() {
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().WORKFLOW)) {
            this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.PROCESS);
        }
        if (::jcall(this.validationDomNodeInterface.isValid_0(), "booleanValue_0")) {
            this.pageContext.getOut_0().print_1(this.validationDomNodeInterface.view_0());
            return ::Integer.valueOf_1(::TagSupport.staticGet_EVAL_BODY_INCLUDE());
        } else {
            this.pageContext.getOut_0().print_1(this.validationDomNodeInterface.validationInfo_0());
            return ::Integer.valueOf_1(::TagSupport.staticGet_SKIP_BODY());
        }
    }
}


