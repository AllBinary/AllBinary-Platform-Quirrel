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

::TagWorkFlowFactory <- class(::JObject) {
    static jclassname = "TagWorkFlowFactory";
    static jpackage = "org.allbinary.logic.control.workflow";
    static jinterfaces = " ";
    static jclinitstate = [0, "TagWorkFlowFactory"];
    logUtil = null;

    function initFields_TagWorkFlowFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::TagWorkFlowFactory.jclinitstate[0] != 3) {
            ::jclinit(::TagWorkFlowFactory);
            if (!("TagWorkFlowFactory.instance" in ::jstatic)) {
                ::jstatic["TagWorkFlowFactory.instance"] <- null;
                ::jstatic["TagWorkFlowFactory.instance"] <- ::TagWorkFlowFactory().jinit_TagWorkFlowFactory_0();
            }
        }
        return ::jstatic["TagWorkFlowFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::TagWorkFlowFactory.jclinitstate[0] != 3) ::jclinit(::TagWorkFlowFactory);
        ::jstatic["TagWorkFlowFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TagWorkFlowFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::TagWorkFlowFactory.staticGet_instance();
    }
    

    function jinit_TagWorkFlowFactory_0() {
        if (::TagWorkFlowFactory.jclinitstate[0] != 3) ::jclinit(::TagWorkFlowFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TagWorkFlowFactory();
        return this;
    }
    

    function getInstance_3(abeClientInformation, propertiesHashMap, pageContext) {
        try {
            local workFlowClassName = propertiesHashMap.get_1(::DynamicObjectData.staticGet_NAME());
            local params = ::jnewarray(2, null);
            local classes = ::jnewarray(2, null);
            classes[0] = ::jgetclass(propertiesHashMap);
            classes[1] = ::AbeFactory.getInstance_0().getClass_2(abeClientInformation, "javax.servlet.jsp.PageContext");
            params[0] = propertiesHashMap;
            params[1] = pageContext;
            return ::AbeFactory.getInstance_0().getInstance_4(abeClientInformation, workFlowClassName, classes, params);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "LicensingException")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR)) {
                local workFlowClassName = propertiesHashMap.get_1(::DynamicObjectData.staticGet_NAME());
                local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                stringBuffer.append_1("Failed To Get Instance: ");
                stringBuffer.append_1(workFlowClassName);
                stringBuffer.append_1("->");
                stringBuffer.append_1(::jcall(::jgetclass(::TagWorkFlowFactory.staticGet_instance()), "getName_0"));
                local commonStrings = ::CommonStrings.getInstance_0();
                this.logUtil.put_4(::jcall(stringBuffer, "toString_0"), this, commonStrings.GET_INSTANCE, e);
            }
            throw e;
            } else if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR)) {
                local workFlowClassName = propertiesHashMap.get_1(::DynamicObjectData.staticGet_NAME());
                local stringBuffer = ::StringMaker().jinit_StringMaker_0();
                stringBuffer.append_1("Failed To Get Instance: ");
                stringBuffer.append_1(workFlowClassName);
                stringBuffer.append_1("->");
                stringBuffer.append_1(::jcall(::jgetclass(::TagWorkFlowFactory.staticGet_instance()), "getName_0"));
                local commonStrings = ::CommonStrings.getInstance_0();
                this.logUtil.put_4(::jcall(stringBuffer, "toString_0"), this, commonStrings.GET_INSTANCE, e);
            }
            throw e;
            } else {
                throw jcaught0;
            }
        }
    }
}


