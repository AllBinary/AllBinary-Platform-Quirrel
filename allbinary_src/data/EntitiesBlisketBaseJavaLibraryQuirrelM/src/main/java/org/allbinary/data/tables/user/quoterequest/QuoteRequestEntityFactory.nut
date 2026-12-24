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
// package org.allbinary.data.tables.user.quoterequest

::QuoteRequestEntityFactory <- class(::JObject) {
    static jclassname = "QuoteRequestEntityFactory";
    static jpackage = "org.allbinary.data.tables.user.quoterequest";
    static jinterfaces = " ";
    static jclinitstate = [0, "QuoteRequestEntityFactory"];
    logUtil = null;

    function initFields_QuoteRequestEntityFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::QuoteRequestEntityFactory.jclinitstate[0] != 3) {
            ::jclinit(::QuoteRequestEntityFactory);
            if (!("QuoteRequestEntityFactory.instance" in ::jstatic)) {
                ::jstatic["QuoteRequestEntityFactory.instance"] <- null;
                ::jstatic["QuoteRequestEntityFactory.instance"] <- ::QuoteRequestEntityFactory().jinit_QuoteRequestEntityFactory_0();
            }
        }
        return ::jstatic["QuoteRequestEntityFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::QuoteRequestEntityFactory.jclinitstate[0] != 3) ::jclinit(::QuoteRequestEntityFactory);
        ::jstatic["QuoteRequestEntityFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::QuoteRequestEntityFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::QuoteRequestEntityFactory.staticGet_instance();
    }
    

    function jinit_QuoteRequestEntityFactory_0() {
        if (::QuoteRequestEntityFactory.jclinitstate[0] != 3) ::jclinit(::QuoteRequestEntityFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_QuoteRequestEntityFactory();
        return this;
    }
    

    function getQuoteRequestEntityInstance_0() {
        try {
            return ::QuoteRequestEntity().jinit_QuoteRequestEntity_0();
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


