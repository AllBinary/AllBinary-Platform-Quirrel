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

::NewWorkFlowFactory <- class(::JObject) {
    static jclassname = "NewWorkFlowFactory";
    static jpackage = "org.allbinary.logic.control.workflow";
    static jinterfaces = " ";
    static jclinitstate = [0, "NewWorkFlowFactory"];
    logUtil = null;

    function initFields_NewWorkFlowFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::NewWorkFlowFactory.jclinitstate[0] != 3) {
            ::jclinit(::NewWorkFlowFactory);
            if (!("NewWorkFlowFactory.instance" in ::jstatic)) {
                ::jstatic["NewWorkFlowFactory.instance"] <- null;
                ::jstatic["NewWorkFlowFactory.instance"] <- ::NewWorkFlowFactory().jinit_NewWorkFlowFactory_0();
            }
        }
        return ::jstatic["NewWorkFlowFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::NewWorkFlowFactory.jclinitstate[0] != 3) ::jclinit(::NewWorkFlowFactory);
        ::jstatic["NewWorkFlowFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NewWorkFlowFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::NewWorkFlowFactory.staticGet_instance();
    }
    

    function jinit_NewWorkFlowFactory_0() {
        if (::NewWorkFlowFactory.jclinitstate[0] != 3) ::jclinit(::NewWorkFlowFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NewWorkFlowFactory();
        return this;
    }
    

    function getInstance_3(abeClientInformation, hashMap, pageContext) {
        try {
            local className = hashMap.get_1(::DynamicObjectData.staticGet_NAME());
            local params = ::jnewarray(2, null);
            local classes = ::jnewarray(2, null);
            classes[0] = ::jgetclass(hashMap);
            classes[1] = ::AbeFactory.getInstance_0().getClass_2(abeClientInformation, "javax.servlet.jsp.PageContext");
            params[0] = hashMap;
            params[1] = pageContext;
            local anyType = ::AbeFactory.getInstance_0().getInstance_4(abeClientInformation, className, classes, params);
            return ::WorkFlowWrapper().jinit_WorkFlowWrapper_1(anyType);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "LicensingException")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR)) {
                local commonStrings = ::CommonStrings.getInstance_0();
                this.logUtil.put_4(commonStrings.EXCEPTION, this, "getInstance(HashMap)", e);
            }
            throw e;
            } else if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR)) {
                local commonStrings = ::CommonStrings.getInstance_0();
                this.logUtil.put_4(commonStrings.EXCEPTION, this, "getInstance(HashMap)", e);
            }
            throw e;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function getInstance_2(abeClientInformation, className) {
        try {
            local stringUtil = ::StringUtil.getInstance_0();
            if (((className != null) && (::jcall(className, "compareTo_1", stringUtil.EMPTY_STRING) != 0))) {
                local anyType = ::AbeFactory.getInstance_0().getInstance_4(abeClientInformation, className, null, null);
                return ::WorkFlowWrapper().jinit_WorkFlowWrapper_1(anyType);
            } else {
                throw ::Exception().jinit_Exception_1("No WorkFlow ClassName");
            }
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "LicensingException")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR)) {
                local commonStrings = ::CommonStrings.getInstance_0();
                this.logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            }
            throw e;
            } else if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR)) {
                local commonStrings = ::CommonStrings.getInstance_0();
                this.logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            }
            throw e;
            } else {
                throw jcaught1;
            }
        }
    }
}


