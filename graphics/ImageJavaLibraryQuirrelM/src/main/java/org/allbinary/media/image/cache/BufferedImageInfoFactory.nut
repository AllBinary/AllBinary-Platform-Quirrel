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

::BufferedImageInfoFactory <- class(::JObject) {
    static jclassname = "BufferedImageInfoFactory";
    static jpackage = "org.allbinary.media.image.cache";
    static jinterfaces = " ";
    static jclinitstate = [0, "BufferedImageInfoFactory"];

    function initFields_BufferedImageInfoFactory() {
    }
    function staticGet_hashMap() {
        if (::BufferedImageInfoFactory.jclinitstate[0] != 3) {
            ::jclinit(::BufferedImageInfoFactory);
            if (!("BufferedImageInfoFactory.hashMap" in ::jstatic)) {
                ::jstatic["BufferedImageInfoFactory.hashMap"] <- null;
                ::jstatic["BufferedImageInfoFactory.hashMap"] <- ::StdUtil.getInstance_0().createHashMap_0();
            }
        }
        return ::jstatic["BufferedImageInfoFactory.hashMap"];
    }
    function staticSet_hashMap(value) {
        if (::BufferedImageInfoFactory.jclinitstate[0] != 3) ::jclinit(::BufferedImageInfoFactory);
        ::jstatic["BufferedImageInfoFactory.hashMap"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::BufferedImageInfoFactory, ["hashMap"]);
    }
    

    function jinit_BufferedImageInfoFactory_0() {
        if (::BufferedImageInfoFactory.jclinitstate[0] != 3) ::jclinit(::BufferedImageInfoFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BufferedImageInfoFactory();
        return this;
    }
    

    function getInstance_3(width, height, type_) {
        if (::BufferedImageInfoFactory.jclinitstate[0] != 3) ::jclinit(::BufferedImageInfoFactory);
        local stringbuffer = ::StringMaker().jinit_StringMaker_0();
        stringbuffer.appendint_1(width);
        stringbuffer.appendint_1(height);
        stringbuffer.appendint_1(type_);
        local key = ::jcall(stringbuffer, "toString_0");
        local bufferedImageInfo = ::BufferedImageInfoFactory.staticGet_hashMap().get_1(key);
        if ((bufferedImageInfo == null)) {
            bufferedImageInfo = ::BufferedImageInfo().jinit_BufferedImageInfo_3(width, height, type_);
            ::BufferedImageInfoFactory.staticGet_hashMap().put_2(key, bufferedImageInfo);
        }
        return bufferedImageInfo;
    }
}


