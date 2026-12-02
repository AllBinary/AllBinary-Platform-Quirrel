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

::ColorCacheable <- class(::JObject) {
    static jclassname = "ColorCacheable";
    static jpackage = "org.allbinary.graphics.color";
    static jinterfaces = " CacheableInterface ";
    key = null;
    color = null;

    function initFields_ColorCacheable() {
        ;
        ;
    }
    

    function jinit_ColorCacheable_1(key) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ColorCacheable();
        this.key = key;
        this.color = ::Color().jinit_Color_1(::jcall((key), "intValue_0"));
        return this;
    }
    

    function getKey_0() {
        return this.key;
    }
    

    function getColor_0() {
        return this.color;
    }
    

    function setColor_1(color) {
        this.color = color;
    }
}


