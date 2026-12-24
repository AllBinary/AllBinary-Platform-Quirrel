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
// package org.allbinary.platform.graphics

::PlatformBitmapBaseFactory <- class(::JObject) {
    static jclassname = "PlatformBitmapBaseFactory";
    static jpackage = "org.allbinary.platform.graphics";
    static jinterfaces = " ";
    static jclinitstate = [0, "PlatformBitmapBaseFactory"];

    function initFields_PlatformBitmapBaseFactory() {
    }

    function jinit_PlatformBitmapBaseFactory_0() {
        if (::PlatformBitmapBaseFactory.jclinitstate[0] != 3) ::jclinit(::PlatformBitmapBaseFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PlatformBitmapBaseFactory();
        return this;
    }
    function staticGet_NULL_PLATFORM_BITMAP_BASE_FACTORY() {
        if (::PlatformBitmapBaseFactory.jclinitstate[0] != 3) {
            ::jclinit(::PlatformBitmapBaseFactory);
            if (!("PlatformBitmapBaseFactory.NULL_PLATFORM_BITMAP_BASE_FACTORY" in ::jstatic)) {
                ::jstatic["PlatformBitmapBaseFactory.NULL_PLATFORM_BITMAP_BASE_FACTORY"] <- null;
                ::jstatic["PlatformBitmapBaseFactory.NULL_PLATFORM_BITMAP_BASE_FACTORY"] <- ::PlatformBitmapBaseFactory().jinit_PlatformBitmapBaseFactory_0();
            }
        }
        return ::jstatic["PlatformBitmapBaseFactory.NULL_PLATFORM_BITMAP_BASE_FACTORY"];
    }
    function staticSet_NULL_PLATFORM_BITMAP_BASE_FACTORY(value) {
        if (::PlatformBitmapBaseFactory.jclinitstate[0] != 3) ::jclinit(::PlatformBitmapBaseFactory);
        ::jstatic["PlatformBitmapBaseFactory.NULL_PLATFORM_BITMAP_BASE_FACTORY"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::PlatformBitmapBaseFactory, ["NULL_PLATFORM_BITMAP_BASE_FACTORY"]);
    }
    

    function createBitmap_1(image) {
        return ::PlatformBitmapBase.staticGet_NULL_PLATFORM_BITMAP_BASE();
    }
}


