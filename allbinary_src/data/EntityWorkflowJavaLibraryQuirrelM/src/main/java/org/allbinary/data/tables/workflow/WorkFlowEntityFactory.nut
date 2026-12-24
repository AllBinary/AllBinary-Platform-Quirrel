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
// package org.allbinary.data.tables.workflow

::WorkFlowEntityFactory <- class(::JObject) {
    static jclassname = "WorkFlowEntityFactory";
    static jpackage = "org.allbinary.data.tables.workflow";
    static jinterfaces = " ";
    static jclinitstate = [0, "WorkFlowEntityFactory"];
    logUtil = null;

    function initFields_WorkFlowEntityFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::WorkFlowEntityFactory.jclinitstate[0] != 3) {
            ::jclinit(::WorkFlowEntityFactory);
            if (!("WorkFlowEntityFactory.instance" in ::jstatic)) {
                ::jstatic["WorkFlowEntityFactory.instance"] <- null;
                ::jstatic["WorkFlowEntityFactory.instance"] <- ::WorkFlowEntityFactory().jinit_WorkFlowEntityFactory_0();
            }
        }
        return ::jstatic["WorkFlowEntityFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::WorkFlowEntityFactory.jclinitstate[0] != 3) ::jclinit(::WorkFlowEntityFactory);
        ::jstatic["WorkFlowEntityFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::WorkFlowEntityFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::WorkFlowEntityFactory.staticGet_instance();
    }
    

    function jinit_WorkFlowEntityFactory_0() {
        if (::WorkFlowEntityFactory.jclinitstate[0] != 3) ::jclinit(::WorkFlowEntityFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_WorkFlowEntityFactory();
        return this;
    }
    

    function create2_0() {
        try {
            return ::WorkFlowEntity().jinit_WorkFlowEntity_0();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR)) {
                this.logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            }
            return null;
            } else {
                throw jcaught0;
            }
        }
    }
}


