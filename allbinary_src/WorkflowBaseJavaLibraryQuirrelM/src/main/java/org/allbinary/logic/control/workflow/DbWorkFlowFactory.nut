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

::DbWorkFlowFactory <- class(::JObject) {
    static jclassname = "DbWorkFlowFactory";
    static jpackage = "org.allbinary.logic.control.workflow";
    static jinterfaces = " ";
    static jclinitstate = [0, "DbWorkFlowFactory"];
    logUtil = null;

    function initFields_DbWorkFlowFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::DbWorkFlowFactory.jclinitstate[0] != 3) {
            ::jclinit(::DbWorkFlowFactory);
            if (!("DbWorkFlowFactory.instance" in ::jstatic)) {
                ::jstatic["DbWorkFlowFactory.instance"] <- null;
                ::jstatic["DbWorkFlowFactory.instance"] <- ::DbWorkFlowFactory().jinit_DbWorkFlowFactory_0();
            }
        }
        return ::jstatic["DbWorkFlowFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::DbWorkFlowFactory.jclinitstate[0] != 3) ::jclinit(::DbWorkFlowFactory);
        ::jstatic["DbWorkFlowFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::DbWorkFlowFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::DbWorkFlowFactory.staticGet_instance();
    }
    

    function jinit_DbWorkFlowFactory_0() {
        if (::DbWorkFlowFactory.jclinitstate[0] != 3) ::jclinit(::DbWorkFlowFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_DbWorkFlowFactory();
        return this;
    }
    

    function getInstance_2(abeClientInformation, hashMap) {
        try {
            local className = hashMap.get_1(::DynamicObjectData.staticGet_NAME());
            local params = ::jnewarray(1, null);
            local classes = ::jnewarray(1, null);
            classes[0] = ::jgetclass(hashMap);
            params[0] = hashMap;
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
}


