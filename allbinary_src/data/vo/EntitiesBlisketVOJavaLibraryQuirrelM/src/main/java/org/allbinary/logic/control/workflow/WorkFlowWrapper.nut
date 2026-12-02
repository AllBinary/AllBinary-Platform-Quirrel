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

::WorkFlowWrapper <- class(::JObject) {
    static jclassname = "WorkFlowWrapper";
    static jpackage = "org.allbinary.logic.control.workflow";
    static jinterfaces = " WorkFlowInterface ";
    logUtil = null;
    commonStrings = null;
    anyType = null;

    function initFields_WorkFlowWrapper() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
    }
    

    function jinit_WorkFlowWrapper_1(anyType) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_WorkFlowWrapper();
        this.anyType = anyType;
        return this;
    }
    

    function getWorkFlowObject_0() {
        return this.anyType;
    }
    

    function getName_0() {
        try {
            local helperClass = ::jgetclass(this.anyType);
            local method = helperClass.getMethod_2("getName", null);
            local result = method.invoke_2(this.anyType, null);
            return result;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local error_ = "Reflection Exception";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "getName()", e);
            }
            throw ::Exception().jinit_Exception_1(error_);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function getStoreName_0() {
        try {
            local helperClass = ::jgetclass(this.anyType);
            local method = helperClass.getMethod_2("getStoreName", null);
            local result = method.invoke_2(this.anyType, null);
            return result;
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            local error_ = "Reflection Exception";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "getStoreName()", e);
            }
            throw ::Exception().jinit_Exception_1(error_);
            } else {
                throw jcaught1;
            }
        }
    }
    

    function process_0() {
        try {
            local helperClass = ::jgetclass(this.anyType);
            local method = helperClass.getMethod_2(this.commonStrings.PROCESS, null);
            local result = method.invoke_2(this.anyType, null);
            return result;
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            local error_ = "Reflection Exception";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().SQLTAGSERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.PROCESS, e);
            }
            throw ::Exception().jinit_Exception_1(error_);
            } else {
                throw jcaught2;
            }
        }
    }
}


