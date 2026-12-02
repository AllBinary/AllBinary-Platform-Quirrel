// Generated Code Do Not Modify
// package org.allbinary.logic.util.cache

::PoolTypeFactory <- class(::JObject) {
    static jclassname = "PoolTypeFactory";
    static jpackage = "org.allbinary.logic.util.cache";
    static jinterfaces = " ";
    VECTOR_POOL = null;

    function initFields_PoolTypeFactory() {
        this.VECTOR_POOL = ::PoolType().jinit_PoolType_1(::CacheTypeFactory.getInstance_0().NO_CACHE);
    }

    function jinit_PoolTypeFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PoolTypeFactory();
        return this;
    }
    function staticGet_instance() {
        if (!("PoolTypeFactory.instance" in ::jstatic)) {
            ::jstatic["PoolTypeFactory.instance"] <- null;
            ::jstatic["PoolTypeFactory.instance"] <- ::PoolTypeFactory().jinit_PoolTypeFactory_0();
        }
        return ::jstatic["PoolTypeFactory.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["PoolTypeFactory.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::PoolTypeFactory.staticGet_instance();
    }
}


