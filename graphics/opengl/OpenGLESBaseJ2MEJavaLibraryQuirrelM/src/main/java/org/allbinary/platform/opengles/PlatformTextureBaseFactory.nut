/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
// package org.allbinary.platform.opengles

::PlatformTextureBaseFactory <- class(::JObject) {
    static jclassname = "PlatformTextureBaseFactory";
    static jpackage = "org.allbinary.platform.opengles";
    static jinterfaces = " ";
    static jclinitstate = [0, "PlatformTextureBaseFactory"];
    commonStrings = null;

    function initFields_PlatformTextureBaseFactory() {
        this.commonStrings = ::CommonStrings.getInstance_0();
    }

    function jinit_PlatformTextureBaseFactory_0() {
        if (::PlatformTextureBaseFactory.jclinitstate[0] != 3) ::jclinit(::PlatformTextureBaseFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PlatformTextureBaseFactory();
        return this;
    }
    function staticGet_NULL_PLATFORM_TEXTURE_BASE_FACTORY() {
        if (::PlatformTextureBaseFactory.jclinitstate[0] != 3) {
            ::jclinit(::PlatformTextureBaseFactory);
            if (!("PlatformTextureBaseFactory.NULL_PLATFORM_TEXTURE_BASE_FACTORY" in ::jstatic)) {
                ::jstatic["PlatformTextureBaseFactory.NULL_PLATFORM_TEXTURE_BASE_FACTORY"] <- null;
                ::jstatic["PlatformTextureBaseFactory.NULL_PLATFORM_TEXTURE_BASE_FACTORY"] <- ::PlatformTextureBaseFactory().jinit_PlatformTextureBaseFactory_0();
            }
        }
        return ::jstatic["PlatformTextureBaseFactory.NULL_PLATFORM_TEXTURE_BASE_FACTORY"];
    }
    function staticSet_NULL_PLATFORM_TEXTURE_BASE_FACTORY(value) {
        if (::PlatformTextureBaseFactory.jclinitstate[0] != 3) ::jclinit(::PlatformTextureBaseFactory);
        ::jstatic["PlatformTextureBaseFactory.NULL_PLATFORM_TEXTURE_BASE_FACTORY"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::PlatformTextureBaseFactory, ["NULL_PLATFORM_TEXTURE_BASE_FACTORY"]);
    }
    

    function load_6(gl, target, level, image, border, flip) {
    }
}


