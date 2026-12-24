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
// package org.allbinary.media.image.comparison.pixel

::PixelDeltaFactory <- class(::JObject) {
    static jclassname = "PixelDeltaFactory";
    static jpackage = "org.allbinary.media.image.comparison.pixel";
    static jinterfaces = " ";
    static jclinitstate = [0, "PixelDeltaFactory"];
    logUtil = null;

    function initFields_PixelDeltaFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_cacheInterface() {
        if (::PixelDeltaFactory.jclinitstate[0] != 3) {
            ::jclinit(::PixelDeltaFactory);
            if (!("PixelDeltaFactory.cacheInterface" in ::jstatic)) {
                ::jstatic["PixelDeltaFactory.cacheInterface"] <- null;
                ::jstatic["PixelDeltaFactory.cacheInterface"] <- null;
            }
        }
        return ::jstatic["PixelDeltaFactory.cacheInterface"];
    }
    function staticSet_cacheInterface(value) {
        if (::PixelDeltaFactory.jclinitstate[0] != 3) ::jclinit(::PixelDeltaFactory);
        ::jstatic["PixelDeltaFactory.cacheInterface"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::PixelDeltaFactory, ["cacheInterface"]);
        {
        local logUtil = ::LogUtil.getInstance_0();
        local commonStrings = ::CommonStrings.getInstance_0();
        local STATIC_BLOCK = "Static Block";
        local instance = "PixelDeltaFactory";
        try {
            logUtil.putF_3(commonStrings.START, instance, STATIC_BLOCK);
            ::PixelDeltaFactory.staticSet_cacheInterface(::CacheInterfaceFactory.getInstance_2(::CacheTypeFactory.getInstance_0().CACHE, ::CachePolicyFactory.getInstance_0().THIRTY_MINUTES_TEN_THOUSAND_MAX));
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
    
    

    function jinit_PixelDeltaFactory_0() {
        if (::PixelDeltaFactory.jclinitstate[0] != 3) ::jclinit(::PixelDeltaFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PixelDeltaFactory();
        return this;
    }
    

    function getInstance_4(x, y, rgb1, rgb2) {
        if (::PixelDeltaFactory.jclinitstate[0] != 3) ::jclinit(::PixelDeltaFactory);
        local point = ::PointFactory.getInstance_0().createXY_2(x, y);
        local colorDelta = ::ColorDeltaFactory.getInstance_2(rgb1, rgb2);
        local pixelDelta = ::PixelDeltaFactory.staticGet_cacheInterface().get_1(::PixelDelta.getKey_2(point, colorDelta));
        if ((pixelDelta == null)) {
            pixelDelta = ::PixelDelta().jinit_PixelDelta_2(point, colorDelta);
        }
        return pixelDelta;
    }
}


