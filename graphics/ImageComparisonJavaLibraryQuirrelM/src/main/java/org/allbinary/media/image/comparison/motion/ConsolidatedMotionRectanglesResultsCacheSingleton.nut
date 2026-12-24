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
// package org.allbinary.media.image.comparison.motion

::ConsolidatedMotionRectanglesResultsCacheSingleton <- class(::JObject) {
    static jclassname = "ConsolidatedMotionRectanglesResultsCacheSingleton";
    static jpackage = "org.allbinary.media.image.comparison.motion";
    static jinterfaces = " ";
    static jclinitstate = [0, "ConsolidatedMotionRectanglesResultsCacheSingleton"];
    logUtil = null;

    function initFields_ConsolidatedMotionRectanglesResultsCacheSingleton() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_cacheInterface() {
        if (::ConsolidatedMotionRectanglesResultsCacheSingleton.jclinitstate[0] != 3) {
            ::jclinit(::ConsolidatedMotionRectanglesResultsCacheSingleton);
            if (!("ConsolidatedMotionRectanglesResultsCacheSingleton.cacheInterface" in ::jstatic)) {
                ::jstatic["ConsolidatedMotionRectanglesResultsCacheSingleton.cacheInterface"] <- null;
                ::jstatic["ConsolidatedMotionRectanglesResultsCacheSingleton.cacheInterface"] <- null;
            }
        }
        return ::jstatic["ConsolidatedMotionRectanglesResultsCacheSingleton.cacheInterface"];
    }
    function staticSet_cacheInterface(value) {
        if (::ConsolidatedMotionRectanglesResultsCacheSingleton.jclinitstate[0] != 3) ::jclinit(::ConsolidatedMotionRectanglesResultsCacheSingleton);
        ::jstatic["ConsolidatedMotionRectanglesResultsCacheSingleton.cacheInterface"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ConsolidatedMotionRectanglesResultsCacheSingleton, ["cacheInterface"]);
        {
        local logUtil = ::LogUtil.getInstance_0();
        local commonStrings = ::CommonStrings.getInstance_0();
        local STATIC_BLOCK = "Static Block";
        local instance = "MotionRectanglesResultsCacheSingleton";
        try {
            logUtil.putF_3(commonStrings.START, instance, STATIC_BLOCK);
            ::ConsolidatedMotionRectanglesResultsCacheSingleton.staticSet_cacheInterface(::CacheInterfaceFactory.getInstance_2(::CacheTypeFactory.getInstance_0().CACHE, ::CachePolicyFactory.getInstance_0().ONE_MINUTE_FIVE_MAX));
            logUtil.putF_3(commonStrings.END, instance, STATIC_BLOCK);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            logUtil.put_4(commonStrings.EXCEPTION, instance, STATIC_BLOCK, e);
            } else {
                throw jcaught0;
            }
        }
        }
    }
    
    

    function jinit_ConsolidatedMotionRectanglesResultsCacheSingleton_0() {
        if (::ConsolidatedMotionRectanglesResultsCacheSingleton.jclinitstate[0] != 3) ::jclinit(::ConsolidatedMotionRectanglesResultsCacheSingleton);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ConsolidatedMotionRectanglesResultsCacheSingleton();
        return this;
    }
    

    function getInstance_0() {
        return ::ConsolidatedMotionRectanglesResultsCacheSingleton.staticGet_cacheInterface();
    }
}


