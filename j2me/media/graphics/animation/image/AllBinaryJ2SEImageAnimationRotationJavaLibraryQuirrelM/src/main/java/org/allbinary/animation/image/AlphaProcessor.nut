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

::AlphaProcessor <- class(::ModifierBaseProcessor) {
    static jclassname = "AlphaProcessor";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " ";
    static jclinitstate = [0, "AlphaProcessor"];

    function initFields_AlphaProcessor() {
    }

    function jinit_AlphaProcessor_0() {
        if (::AlphaProcessor.jclinitstate[0] != 3) ::jclinit(::AlphaProcessor);
        ::ModifierBaseProcessor.jinit_ModifierBaseProcessor_0.call(this);
        this.initFields_AlphaProcessor();
        return this;
    }
    function staticGet_instanceC() {
        if (::AlphaProcessor.jclinitstate[0] != 3) {
            ::jclinit(::AlphaProcessor);
            if (!("AlphaProcessor.instanceC" in ::jstatic)) {
                ::jstatic["AlphaProcessor.instanceC"] <- null;
                ::jstatic["AlphaProcessor.instanceC"] <- ::AlphaProcessor().jinit_AlphaProcessor_0();
            }
        }
        return ::jstatic["AlphaProcessor.instanceC"];
    }
    function staticSet_instanceC(value) {
        if (::AlphaProcessor.jclinitstate[0] != 3) ::jclinit(::AlphaProcessor);
        ::jstatic["AlphaProcessor.instanceC"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AlphaProcessor, ["instanceC"]);
    }
    

    function getInstance_0() {
        return ::AlphaProcessor.staticGet_instanceC();
    }
    

    function updateAlpha_5(imageModifierUtil, originalImage, imageToShow, index, alpha) {
        imageModifierUtil.setAlpha_4(originalImage, imageToShow, index, alpha);
    }
}


