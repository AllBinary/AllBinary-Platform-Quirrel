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
// package org.allbinary.media.image

::ImageSwtUtil <- class(::JObject) {
    static jclassname = "ImageSwtUtil";
    static jpackage = "org.allbinary.media.image";
    static jinterfaces = " ";

    function initFields_ImageSwtUtil() {
    }

    function jinit_ImageSwtUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ImageSwtUtil();
        return this;
    }
    function staticGet_instance() {
        if (!("ImageSwtUtil.instance" in ::jstatic)) {
            ::jstatic["ImageSwtUtil.instance"] <- null;
            ::jstatic["ImageSwtUtil.instance"] <- ::ImageSwtUtil().jinit_ImageSwtUtil_0();
        }
        return ::jstatic["ImageSwtUtil.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["ImageSwtUtil.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::ImageSwtUtil.staticGet_instance();
    }
}


