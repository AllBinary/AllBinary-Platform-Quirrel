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
::PostLoadPlatformImage <- class(::PlatformImage) {
    static jclassname = "PostLoadPlatformImage";
    static jpackage = "javax.microedition.lcdui";
    static jinterfaces = " ";

    function initFields_PostLoadPlatformImage() {
    }

    function jinit_PostLoadPlatformImage_0() {
        ::PlatformImage.jinit_PlatformImage_0.call(this);
        this.initFields_PostLoadPlatformImage();
        return this;
    }
    function staticGet_instance() {
        if (!("PostLoadPlatformImage.instance" in ::jstatic)) {
            ::jstatic["PostLoadPlatformImage.instance"] <- null;
            ::jstatic["PostLoadPlatformImage.instance"] <- ::PostLoadPlatformImage().jinit_PostLoadPlatformImage_0();
        }
        return ::jstatic["PostLoadPlatformImage.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["PostLoadPlatformImage.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::PostLoadPlatformImage.staticGet_instance();
    }
}


