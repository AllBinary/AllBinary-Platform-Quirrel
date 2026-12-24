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
// package javax.microedition.lcdui

//PlatformNullImageJavaLibrary
::PreLoadPlatformImage <- class(::PlatformImage) {
    static jclassname = "PreLoadPlatformImage";
    static jpackage = "javax.microedition.lcdui";
    static jinterfaces = " ";
    static jclinitstate = [0, "PreLoadPlatformImage"];

    function initFields_PreLoadPlatformImage() {
    }

    function jinit_PreLoadPlatformImage_0() {
        if (::PreLoadPlatformImage.jclinitstate[0] != 3) ::jclinit(::PreLoadPlatformImage);
        ::PlatformImage.jinit_PlatformImage_0.call(this);
        this.initFields_PreLoadPlatformImage();
        return this;
    }
    function staticGet_instance() {
        if (::PreLoadPlatformImage.jclinitstate[0] != 3) {
            ::jclinit(::PreLoadPlatformImage);
            if (!("PreLoadPlatformImage.instance" in ::jstatic)) {
                ::jstatic["PreLoadPlatformImage.instance"] <- null;
                ::jstatic["PreLoadPlatformImage.instance"] <- ::PreLoadPlatformImage().jinit_PreLoadPlatformImage_0();
            }
        }
        return ::jstatic["PreLoadPlatformImage.instance"];
    }
    function staticSet_instance(value) {
        if (::PreLoadPlatformImage.jclinitstate[0] != 3) ::jclinit(::PreLoadPlatformImage);
        ::jstatic["PreLoadPlatformImage.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::PreLoadPlatformImage, ["instance"]);
    }
    

    function getInstance_0() {
        return ::PreLoadPlatformImage.staticGet_instance();
    }
}


