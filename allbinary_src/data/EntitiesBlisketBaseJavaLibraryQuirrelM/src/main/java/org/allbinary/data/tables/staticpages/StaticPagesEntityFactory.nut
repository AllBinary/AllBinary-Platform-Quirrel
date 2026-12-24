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
// package org.allbinary.data.tables.staticpages

::StaticPagesEntityFactory <- class(::JObject) {
    static jclassname = "StaticPagesEntityFactory";
    static jpackage = "org.allbinary.data.tables.staticpages";
    static jinterfaces = " ";
    static jclinitstate = [0, "StaticPagesEntityFactory"];
    logUtil = null;

    function initFields_StaticPagesEntityFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::StaticPagesEntityFactory.jclinitstate[0] != 3) {
            ::jclinit(::StaticPagesEntityFactory);
            if (!("StaticPagesEntityFactory.instance" in ::jstatic)) {
                ::jstatic["StaticPagesEntityFactory.instance"] <- null;
                ::jstatic["StaticPagesEntityFactory.instance"] <- ::StaticPagesEntityFactory().jinit_StaticPagesEntityFactory_0();
            }
        }
        return ::jstatic["StaticPagesEntityFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::StaticPagesEntityFactory.jclinitstate[0] != 3) ::jclinit(::StaticPagesEntityFactory);
        ::jstatic["StaticPagesEntityFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::StaticPagesEntityFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::StaticPagesEntityFactory.staticGet_instance();
    }
    

    function jinit_StaticPagesEntityFactory_0() {
        if (::StaticPagesEntityFactory.jclinitstate[0] != 3) ::jclinit(::StaticPagesEntityFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_StaticPagesEntityFactory();
        return this;
    }
    

    function getStaticPagesEntityInstance_0() {
        try {
            return ::StaticPagesEntity().jinit_StaticPagesEntity_0();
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


