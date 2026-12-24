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

::PlatformBitmapBase <- class(::JObject) {
    static jclassname = "PlatformBitmapBase";
    static jpackage = "org.allbinary.platform.graphics";
    static jinterfaces = " ";
    static jclinitstate = [0, "PlatformBitmapBase"];
    alpha = 0;
    basicColor = null;

    function initFields_PlatformBitmapBase() {
        this.alpha = 255;
        this.basicColor = ::BasicColorFactory.getInstance_0().NULL_COLOR;
    }

    function jinit_PlatformBitmapBase_0() {
        if (::PlatformBitmapBase.jclinitstate[0] != 3) ::jclinit(::PlatformBitmapBase);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PlatformBitmapBase();
        return this;
    }
    function staticGet_NULL_PLATFORM_BITMAP_BASE() {
        if (::PlatformBitmapBase.jclinitstate[0] != 3) {
            ::jclinit(::PlatformBitmapBase);
            if (!("PlatformBitmapBase.NULL_PLATFORM_BITMAP_BASE" in ::jstatic)) {
                ::jstatic["PlatformBitmapBase.NULL_PLATFORM_BITMAP_BASE"] <- null;
                ::jstatic["PlatformBitmapBase.NULL_PLATFORM_BITMAP_BASE"] <- ::PlatformBitmapBase().jinit_PlatformBitmapBase_0();
            }
        }
        return ::jstatic["PlatformBitmapBase.NULL_PLATFORM_BITMAP_BASE"];
    }
    function staticSet_NULL_PLATFORM_BITMAP_BASE(value) {
        if (::PlatformBitmapBase.jclinitstate[0] != 3) ::jclinit(::PlatformBitmapBase);
        ::jstatic["PlatformBitmapBase.NULL_PLATFORM_BITMAP_BASE"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::PlatformBitmapBase, ["NULL_PLATFORM_BITMAP_BASE"]);
    }
    

    function getWidth_0() {
        return 0;
    }
    

    function getHeight_0() {
        return 0;
    }
    

    function getImage_0() {
        return ::NullImage.staticGet_NULL_IMAGE();
    }
}


