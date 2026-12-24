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
// package org.allbinary.logic.visual.transform.template

::TransformTemplateFactory <- class(::JObject) {
    static jclassname = "TransformTemplateFactory";
    static jpackage = "org.allbinary.logic.visual.transform.template";
    static jinterfaces = " ";
    static jclinitstate = [0, "TransformTemplateFactory"];
    logUtil = null;

    function initFields_TransformTemplateFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::TransformTemplateFactory.jclinitstate[0] != 3) {
            ::jclinit(::TransformTemplateFactory);
            if (!("TransformTemplateFactory.instance" in ::jstatic)) {
                ::jstatic["TransformTemplateFactory.instance"] <- null;
                ::jstatic["TransformTemplateFactory.instance"] <- ::TransformTemplateFactory().jinit_TransformTemplateFactory_0();
            }
        }
        return ::jstatic["TransformTemplateFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::TransformTemplateFactory.jclinitstate[0] != 3) ::jclinit(::TransformTemplateFactory);
        ::jstatic["TransformTemplateFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TransformTemplateFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::TransformTemplateFactory.staticGet_instance();
    }
    

    function jinit_TransformTemplateFactory_0() {
        if (::TransformTemplateFactory.jclinitstate[0] != 3) ::jclinit(::TransformTemplateFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TransformTemplateFactory();
        return this;
    }
    

    function getInstance_4(abeClientInformation, templateName, propertiesHashMap, pageContext) {
        try {
            local transformInfoEntity = ::TransformInfoEntityBuilder.getInstance_0();
            local transformInfoInterface = transformInfoEntity.get_3(templateName, propertiesHashMap, pageContext);
            return ::TransformInfoObjectFactory.getInstance_0().getInstance_2(abeClientInformation, transformInfoInterface);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local error_ = "Failed To Get Instance";
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERFACTORYERROR)) {
                this.logUtil.put_4(((error_ + templateName) + "->TemplateFactory"), this, "getInstance(viewName, HashMap, PageContext)", e);
            }
            throw e;
            } else {
                throw jcaught0;
            }
        }
    }
}


