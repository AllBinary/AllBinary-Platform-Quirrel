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
// package org.allbinary.logic.util.cache

::CachePolicyFactory <- class(::JObject) {
    static jclassname = "CachePolicyFactory";
    static jpackage = "org.allbinary.logic.util.cache";
    static jinterfaces = " ";
    static jclinitstate = [0, "CachePolicyFactory"];
    NAME = null;
    MAX_TIME_THOUSAND_MAX = null;
    THIRTY_MINUTES_TEN_THOUSAND_MAX = null;
    THIRTY_MINUTES_FIFTY_THOUSAND_MAX = null;
    ONE_MINUTE_FIVE_MAX = null;
    ONE_MINUTE_TEN_MAX = null;
    ONE_MINUTE_ONE_HUNDRED_MAX = null;

    function initFields_CachePolicyFactory() {
        this.NAME = "lru";
        this.MAX_TIME_THOUSAND_MAX = ::CachePolicy().jinit_CachePolicy_3(this.NAME, ::Long.staticGet_MAX_VALUE(), 1000);
        this.THIRTY_MINUTES_TEN_THOUSAND_MAX = ::CachePolicy().jinit_CachePolicy_3(this.NAME, ::jint(::jint(1000 * 60) * 30), 10000);
        this.THIRTY_MINUTES_FIFTY_THOUSAND_MAX = ::CachePolicy().jinit_CachePolicy_3(this.NAME, ::jint(::jint(1000 * 60) * 30), 100000);
        this.ONE_MINUTE_FIVE_MAX = ::CachePolicy().jinit_CachePolicy_3(this.NAME, ::jint(::jint(1000 * 60) * 1), 5);
        this.ONE_MINUTE_TEN_MAX = ::CachePolicy().jinit_CachePolicy_3(this.NAME, ::jint(::jint(1000 * 60) * 1), 10);
        this.ONE_MINUTE_ONE_HUNDRED_MAX = ::CachePolicy().jinit_CachePolicy_3(this.NAME, ::jint(::jint(1000 * 60) * 1), 100);
    }

    function jinit_CachePolicyFactory_0() {
        if (::CachePolicyFactory.jclinitstate[0] != 3) ::jclinit(::CachePolicyFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CachePolicyFactory();
        return this;
    }
    function staticGet_instance() {
        if (::CachePolicyFactory.jclinitstate[0] != 3) {
            ::jclinit(::CachePolicyFactory);
            if (!("CachePolicyFactory.instance" in ::jstatic)) {
                ::jstatic["CachePolicyFactory.instance"] <- null;
                ::jstatic["CachePolicyFactory.instance"] <- ::CachePolicyFactory().jinit_CachePolicyFactory_0();
            }
        }
        return ::jstatic["CachePolicyFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::CachePolicyFactory.jclinitstate[0] != 3) ::jclinit(::CachePolicyFactory);
        ::jstatic["CachePolicyFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::CachePolicyFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::CachePolicyFactory.staticGet_instance();
    }
}


