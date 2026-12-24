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
// package org.allbinary.graphics.color

::ColorCacheFactory <- class(::JObject) {
    static jclassname = "ColorCacheFactory";
    static jpackage = "org.allbinary.graphics.color";
    static jinterfaces = " ";
    static jclinitstate = [0, "ColorCacheFactory"];

    function initFields_ColorCacheFactory() {
    }
    function staticGet_cacheInterface() {
        if (::ColorCacheFactory.jclinitstate[0] != 3) {
            ::jclinit(::ColorCacheFactory);
            if (!("ColorCacheFactory.cacheInterface" in ::jstatic)) {
                ::jstatic["ColorCacheFactory.cacheInterface"] <- null;
                ::jstatic["ColorCacheFactory.cacheInterface"] <- null;
            }
        }
        return ::jstatic["ColorCacheFactory.cacheInterface"];
    }
    function staticSet_cacheInterface(value) {
        if (::ColorCacheFactory.jclinitstate[0] != 3) ::jclinit(::ColorCacheFactory);
        ::jstatic["ColorCacheFactory.cacheInterface"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ColorCacheFactory, ["cacheInterface"]);
        {
        local logUtil = ::LogUtil.getInstance_0();
        local commonStrings = ::CommonStrings.getInstance_0();
        local STATIC_BLOCK = "Static Block";
        try {
            logUtil.putF_3(commonStrings.START, "org.allbinary.graphics.color.ColorCacheFactory", STATIC_BLOCK);
            ::ColorCacheFactory.staticSet_cacheInterface(::AutomaticCacheInterfaceFactory.getInstance_3(::ColorCacheableFactory().jinit_ColorCacheableFactory_0(), ::CacheTypeFactory.getInstance_0().CACHE, ::CachePolicyFactory.getInstance_0().THIRTY_MINUTES_TEN_THOUSAND_MAX));
            logUtil.putF_3(commonStrings.END, "org.allbinary.graphics.color.ColorCacheFactory", STATIC_BLOCK);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            logUtil.put_4(commonStrings.EXCEPTION, "org.allbinary.graphics.color.ColorCacheFactory", STATIC_BLOCK, e);
            } else {
                throw jcaught0;
            }
        }
        }
    }
    
    

    function jinit_ColorCacheFactory_0() {
        if (::ColorCacheFactory.jclinitstate[0] != 3) ::jclinit(::ColorCacheFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ColorCacheFactory();
        return this;
    }
    

    function getInstance_0() {
        return ::ColorCacheFactory.staticGet_cacheInterface();
    }
}


