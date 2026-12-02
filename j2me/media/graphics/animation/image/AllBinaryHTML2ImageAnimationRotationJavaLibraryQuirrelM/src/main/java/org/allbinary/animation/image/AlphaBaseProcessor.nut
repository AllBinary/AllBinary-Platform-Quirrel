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

::AlphaBaseProcessor <- class(::JObject) {
    static jclassname = "AlphaBaseProcessor";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " ";

    function initFields_AlphaBaseProcessor() {
    }

    function jinit_AlphaBaseProcessor_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AlphaBaseProcessor();
        return this;
    }
    function staticGet_instance() {
        if (!("AlphaBaseProcessor.instance" in ::jstatic)) {
            ::jstatic["AlphaBaseProcessor.instance"] <- null;
            ::jstatic["AlphaBaseProcessor.instance"] <- ::AlphaBaseProcessor().jinit_AlphaBaseProcessor_0();
        }
        return ::jstatic["AlphaBaseProcessor.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["AlphaBaseProcessor.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::AlphaBaseProcessor.staticGet_instance();
    }
    

    function setAlpha_4(imageModifierUtil, originalImage, imageToShow, alpha) {
    }
}


