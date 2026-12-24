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
// package org.allbinary.media.image.comparison.color

::ColorDeltaFactory <- class(::JObject) {
    static jclassname = "ColorDeltaFactory";
    static jpackage = "org.allbinary.media.image.comparison.color";
    static jinterfaces = " ";
    static jclinitstate = [0, "ColorDeltaFactory"];
    logUtil = null;

    function initFields_ColorDeltaFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_cacheInterface() {
        if (::ColorDeltaFactory.jclinitstate[0] != 3) {
            ::jclinit(::ColorDeltaFactory);
            if (!("ColorDeltaFactory.cacheInterface" in ::jstatic)) {
                ::jstatic["ColorDeltaFactory.cacheInterface"] <- null;
                ::jstatic["ColorDeltaFactory.cacheInterface"] <- null;
            }
        }
        return ::jstatic["ColorDeltaFactory.cacheInterface"];
    }
    function staticSet_cacheInterface(value) {
        if (::ColorDeltaFactory.jclinitstate[0] != 3) ::jclinit(::ColorDeltaFactory);
        ::jstatic["ColorDeltaFactory.cacheInterface"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ColorDeltaFactory, ["cacheInterface"]);
        {
        local logUtil = ::LogUtil.getInstance_0();
        local commonStrings = ::CommonStrings.getInstance_0();
        local STATIC_BLOCK = "Static Block";
        local instance = "ColorDeltaFactory";
        try {
            logUtil.putF_3(commonStrings.START, instance, STATIC_BLOCK);
            ::ColorDeltaFactory.staticSet_cacheInterface(::CacheInterfaceFactory.getInstance_2(::CacheTypeFactory.getInstance_0().CACHE, ::CachePolicyFactory.getInstance_0().THIRTY_MINUTES_TEN_THOUSAND_MAX));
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
    
    

    function jinit_ColorDeltaFactory_0() {
        if (::ColorDeltaFactory.jclinitstate[0] != 3) ::jclinit(::ColorDeltaFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ColorDeltaFactory();
        return this;
    }
    

    function getInstance_2(rgb1, rgb2) {
        if (::ColorDeltaFactory.jclinitstate[0] != 3) ::jclinit(::ColorDeltaFactory);
        local colorDelta = ::ColorDeltaFactory.staticGet_cacheInterface().get_1(::ColorDelta.getKey_2(rgb1, rgb2));
        if ((colorDelta == null)) {
            colorDelta = ::ColorDelta().jinit_ColorDelta_2(rgb1, rgb2);
        }
        return colorDelta;
    }
}


