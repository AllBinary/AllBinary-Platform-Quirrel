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
// package org.allbinary.input.media.image.capture

::CapturedBufferedImagesCacheSingleton <- class(::JObject) {
    static jclassname = "CapturedBufferedImagesCacheSingleton";
    static jpackage = "org.allbinary.input.media.image.capture";
    static jinterfaces = " ";
    static jclinitstate = [0, "CapturedBufferedImagesCacheSingleton"];
    logUtil = null;

    function initFields_CapturedBufferedImagesCacheSingleton() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_cacheInterface() {
        if (::CapturedBufferedImagesCacheSingleton.jclinitstate[0] != 3) {
            ::jclinit(::CapturedBufferedImagesCacheSingleton);
            if (!("CapturedBufferedImagesCacheSingleton.cacheInterface" in ::jstatic)) {
                ::jstatic["CapturedBufferedImagesCacheSingleton.cacheInterface"] <- null;
                ::jstatic["CapturedBufferedImagesCacheSingleton.cacheInterface"] <- null;
            }
        }
        return ::jstatic["CapturedBufferedImagesCacheSingleton.cacheInterface"];
    }
    function staticSet_cacheInterface(value) {
        if (::CapturedBufferedImagesCacheSingleton.jclinitstate[0] != 3) ::jclinit(::CapturedBufferedImagesCacheSingleton);
        ::jstatic["CapturedBufferedImagesCacheSingleton.cacheInterface"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::CapturedBufferedImagesCacheSingleton, ["cacheInterface"]);
        {
        local logUtil = ::LogUtil.getInstance_0();
        local commonStrings = ::CommonStrings.getInstance_0();
        local STATIC_BLOCK = "Static Block";
        local instance = "CapturedBufferedImagesCacheSingleton";
        try {
            logUtil.putF_3(commonStrings.START, instance, STATIC_BLOCK);
            ::CapturedBufferedImagesCacheSingleton.staticSet_cacheInterface(::CacheInterfaceFactory.getInstance_2((::CacheTypeFactory.getInstance_0().SET), (::CachePolicyFactory.getInstance_0().ONE_MINUTE_FIVE_MAX)));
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
    

    function jinit_CapturedBufferedImagesCacheSingleton_0() {
        if (::CapturedBufferedImagesCacheSingleton.jclinitstate[0] != 3) ::jclinit(::CapturedBufferedImagesCacheSingleton);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CapturedBufferedImagesCacheSingleton();
        return this;
    }
    

    function getInstance_0() {
        return ::CapturedBufferedImagesCacheSingleton.staticGet_cacheInterface();
    }
    
}


