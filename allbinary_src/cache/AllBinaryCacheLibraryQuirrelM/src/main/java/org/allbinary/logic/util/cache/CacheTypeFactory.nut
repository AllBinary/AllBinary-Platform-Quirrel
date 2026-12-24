// Generated Code Do Not Modify
// package org.allbinary.logic.util.cache

::CacheTypeFactory <- class(::JObject) {
    static jclassname = "CacheTypeFactory";
    static jpackage = "org.allbinary.logic.util.cache";
    static jinterfaces = " ";
    static jclinitstate = [0, "CacheTypeFactory"];
    NO_CACHE = null;
    CACHE = null;
    SET = null;
    CACHE_VECTOR = null;

    function initFields_CacheTypeFactory() {
        this.NO_CACHE = ::CacheType().jinit_CacheType_2(::StringUtil.getInstance_0().EMPTY_STRING, ::StringUtil.getInstance_0().EMPTY_STRING);
        this.CACHE = ::CacheType().jinit_CacheType_2(::StringUtil.getInstance_0().EMPTY_STRING, ::StringUtil.getInstance_0().EMPTY_STRING);
        this.SET = ::CacheType().jinit_CacheType_2(::StringUtil.getInstance_0().EMPTY_STRING, "Set");
        this.CACHE_VECTOR = ::CacheType().jinit_CacheType_2(::StringUtil.getInstance_0().EMPTY_STRING, ::StringUtil.getInstance_0().EMPTY_STRING);
    }

    function jinit_CacheTypeFactory_0() {
        if (::CacheTypeFactory.jclinitstate[0] != 3) ::jclinit(::CacheTypeFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CacheTypeFactory();
        return this;
    }
    function staticGet_instance() {
        if (::CacheTypeFactory.jclinitstate[0] != 3) {
            ::jclinit(::CacheTypeFactory);
            if (!("CacheTypeFactory.instance" in ::jstatic)) {
                ::jstatic["CacheTypeFactory.instance"] <- null;
                ::jstatic["CacheTypeFactory.instance"] <- ::CacheTypeFactory().jinit_CacheTypeFactory_0();
            }
        }
        return ::jstatic["CacheTypeFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::CacheTypeFactory.jclinitstate[0] != 3) ::jclinit(::CacheTypeFactory);
        ::jstatic["CacheTypeFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::CacheTypeFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::CacheTypeFactory.staticGet_instance();
    }
}


