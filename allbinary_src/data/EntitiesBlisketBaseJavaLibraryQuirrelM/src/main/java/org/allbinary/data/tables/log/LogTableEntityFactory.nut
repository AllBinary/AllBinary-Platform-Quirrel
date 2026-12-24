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
// package org.allbinary.data.tables.log

::LogTableEntityFactory <- class(::JObject) {
    static jclassname = "LogTableEntityFactory";
    static jpackage = "org.allbinary.data.tables.log";
    static jinterfaces = " ";
    static jclinitstate = [0, "LogTableEntityFactory"];
    logUtil = null;

    function initFields_LogTableEntityFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::LogTableEntityFactory.jclinitstate[0] != 3) {
            ::jclinit(::LogTableEntityFactory);
            if (!("LogTableEntityFactory.instance" in ::jstatic)) {
                ::jstatic["LogTableEntityFactory.instance"] <- null;
                ::jstatic["LogTableEntityFactory.instance"] <- ::LogTableEntityFactory().jinit_LogTableEntityFactory_0();
            }
        }
        return ::jstatic["LogTableEntityFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::LogTableEntityFactory.jclinitstate[0] != 3) ::jclinit(::LogTableEntityFactory);
        ::jstatic["LogTableEntityFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::LogTableEntityFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::LogTableEntityFactory.staticGet_instance();
    }
    

    function jinit_LogTableEntityFactory_0() {
        if (::LogTableEntityFactory.jclinitstate[0] != 3) ::jclinit(::LogTableEntityFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LogTableEntityFactory();
        return this;
    }
    

    function getLogTableEntityInstance_0() {
        try {
            return ::LogTableEntity().jinit_LogTableEntity_0();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().ENTITYFACTORYERROR)) {
                local commonStrings = ::CommonStrings.getInstance_0();
                this.logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            }
            return null;
            } else {
                throw jcaught0;
            }
        }
    }
}


