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
// package org.allbinary.media.image.cache

::BufferedImagePoolSingleton <- class(::JObject) {
    static jclassname = "BufferedImagePoolSingleton";
    static jpackage = "org.allbinary.media.image.cache";
    static jinterfaces = " ";
    static jclinitstate = [0, "BufferedImagePoolSingleton"];

    function initFields_BufferedImagePoolSingleton() {
    }
    function staticGet_poolInterface() {
        if (::BufferedImagePoolSingleton.jclinitstate[0] != 3) {
            ::jclinit(::BufferedImagePoolSingleton);
            if (!("BufferedImagePoolSingleton.poolInterface" in ::jstatic)) {
                ::jstatic["BufferedImagePoolSingleton.poolInterface"] <- null;
                ::jstatic["BufferedImagePoolSingleton.poolInterface"] <- null;
            }
        }
        return ::jstatic["BufferedImagePoolSingleton.poolInterface"];
    }
    function staticSet_poolInterface(value) {
        if (::BufferedImagePoolSingleton.jclinitstate[0] != 3) ::jclinit(::BufferedImagePoolSingleton);
        ::jstatic["BufferedImagePoolSingleton.poolInterface"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::BufferedImagePoolSingleton, ["poolInterface"]);
        {
        local logUtil = ::LogUtil.getInstance_0();
        local commonStrings = ::CommonStrings.getInstance_0();
        local STATIC_BLOCK = "Static Block";
        local instance = "BufferedImagePoolSingleton";
        try {
            logUtil.putF_3(commonStrings.START, instance, STATIC_BLOCK);
            ::BufferedImagePoolSingleton.staticSet_poolInterface(::PoolInterfaceFactory.getInstance_3(::BufferedImageCacheableFactory().jinit_BufferedImageCacheableFactory_0(), ::PoolTypeFactory.getInstance_0().VECTOR_POOL, ::CachePolicyFactory.getInstance_0().MAX_TIME_THOUSAND_MAX));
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
    
    

    function jinit_BufferedImagePoolSingleton_0() {
        if (::BufferedImagePoolSingleton.jclinitstate[0] != 3) ::jclinit(::BufferedImagePoolSingleton);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BufferedImagePoolSingleton();
        return this;
    }
    

    function getInstance_0() {
        return ::BufferedImagePoolSingleton.staticGet_poolInterface();
    }
}


