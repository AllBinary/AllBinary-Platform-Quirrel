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
// package org.allbinary.logic.control.workflow

::StoreWorkFlowWrapper <- class(::WorkFlowWrapper) {
    static jclassname = "StoreWorkFlowWrapper";
    static jpackage = "org.allbinary.logic.control.workflow";
    static jinterfaces = " ";
    logUtil = null;

    function initFields_StoreWorkFlowWrapper() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_StoreWorkFlowWrapper_1(anyType) {
        ::WorkFlowWrapper.jinit_WorkFlowWrapper_1.call(this, anyType);
        this.initFields_StoreWorkFlowWrapper();
        return this;
    }
    

    function getStoreName_0() {
        try {
            local helperClass = ::jgetclass(this.getWorkFlowObject_0());
            local method = helperClass.getMethod_2("getStoreName", null);
            local result = method.invoke_2(this.getWorkFlowObject_0(), null);
            return result;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local error_ = "Reflection Exception";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                local commonStrings = ::CommonStrings.getInstance_0();
                this.logUtil.put_4(commonStrings.EXCEPTION, this, "getStoreName()", e);
            }
            throw ::Exception().jinit_Exception_1(error_);
            } else {
                throw jcaught0;
            }
        }
    }
}


