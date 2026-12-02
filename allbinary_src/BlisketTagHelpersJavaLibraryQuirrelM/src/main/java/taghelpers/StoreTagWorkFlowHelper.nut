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

::StoreTagWorkFlowHelper <- class(::TagHelper) {
    static jclassname = "StoreTagWorkFlowHelper";
    static jpackage = "taghelpers";
    static jinterfaces = " ";
    logUtil = null;
    abeClientInformation = null;
    storeWorkFlowInterface = null;

    function initFields_StoreTagWorkFlowHelper() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.abeClientInformation = ::ServiceClientInformationInterfaceFactory.getInstance_0();
        ;
    }
    

    function jinit_StoreTagWorkFlowHelper_2(hashMap, pageContext) {
        ::TagHelper.jinit_TagHelper_0.call(this);
        this.initFields_StoreTagWorkFlowHelper();
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPER)) {
            this.logUtil.putF_3(("Properties: " + ::jcall(hashMap, "toString_0")), this, "StoreTagWorkFlowHelper()");
        }
        this.storeWorkFlowInterface = ::StoreTagWorkFlowFactory.getInstance_0().getInstance_3(this.abeClientInformation, hashMap, pageContext);
        return this;
    }
    

    function process_0() {
        try {
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPER)) {
                this.logUtil.putF_3("Process", this, this.commonStrings.PROCESS);
            }
            return this.storeWorkFlowInterface.process_0();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local error_ = "Failed to process workflow: ";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "view()", e);
            }
            throw e;
            } else {
                throw jcaught0;
            }
        }
    }
}


