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
// package org.allbinary.animation.image

::ScaleBaseProcessor <- class(::JObject) {
    static jclassname = "ScaleBaseProcessor";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " ";
    static jclinitstate = [0, "ScaleBaseProcessor"];

    function initFields_ScaleBaseProcessor() {
    }

    function jinit_ScaleBaseProcessor_0() {
        if (::ScaleBaseProcessor.jclinitstate[0] != 3) ::jclinit(::ScaleBaseProcessor);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ScaleBaseProcessor();
        return this;
    }
    function staticGet_instance() {
        if (::ScaleBaseProcessor.jclinitstate[0] != 3) {
            ::jclinit(::ScaleBaseProcessor);
            if (!("ScaleBaseProcessor.instance" in ::jstatic)) {
                ::jstatic["ScaleBaseProcessor.instance"] <- null;
                ::jstatic["ScaleBaseProcessor.instance"] <- ::ScaleBaseProcessor().jinit_ScaleBaseProcessor_0();
            }
        }
        return ::jstatic["ScaleBaseProcessor.instance"];
    }
    function staticSet_instance(value) {
        if (::ScaleBaseProcessor.jclinitstate[0] != 3) ::jclinit(::ScaleBaseProcessor);
        ::jstatic["ScaleBaseProcessor.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ScaleBaseProcessor, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ScaleBaseProcessor.staticGet_instance();
    }
    

    function update_8(originalImage, originalImageArray, imageToShowArray, index, scaleX, scaleY, maxScaleX, maxScaleY) {
    }
}


