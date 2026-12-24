/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.image

//ImageCacheBaseJavaLibrary - J2ME
::ImageFactory <- class(::JObject) {
    static jclassname = "ImageFactory";
    static jpackage = "org.allbinary.image";
    static jinterfaces = " ";
    static jclinitstate = [0, "ImageFactory"];

    function initFields_ImageFactory() {
    }

    function jinit_ImageFactory_0() {
        if (::ImageFactory.jclinitstate[0] != 3) ::jclinit(::ImageFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ImageFactory();
        return this;
    }
    function staticGet_instance() {
        if (::ImageFactory.jclinitstate[0] != 3) {
            ::jclinit(::ImageFactory);
            if (!("ImageFactory.instance" in ::jstatic)) {
                ::jstatic["ImageFactory.instance"] <- null;
                ::jstatic["ImageFactory.instance"] <- ::ImageFactory().jinit_ImageFactory_0();
            }
        }
        return ::jstatic["ImageFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::ImageFactory.jclinitstate[0] != 3) ::jclinit(::ImageFactory);
        ::jstatic["ImageFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ImageFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ImageFactory.staticGet_instance();
    }
    

    function createImageUrl_1(url) {
        return ::Image.createImage_1(url);
    }
    

    function createImage_3(caller, width, height) {
        return ::MIDPUtil.getInstance_0().createImageWH_2(width, height);
    }
    

    function createImageFromInputStream_2(key, inputStream) {
        local image = ::MIDPUtil.getInstance_0().createImageFromInputStream_1(inputStream);
        return image;
    }
    

    function createImageFromInputStream_1(inputStream) {
        return ::MIDPUtil.getInstance_0().createImageFromInputStream_1(inputStream);
    }
}


