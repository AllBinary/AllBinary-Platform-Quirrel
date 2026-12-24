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

::ModifierBaseProcessor <- class(::JObject) {
    static jclassname = "ModifierBaseProcessor";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " ";
    static jclinitstate = [0, "ModifierBaseProcessor"];

    function initFields_ModifierBaseProcessor() {
    }

    function jinit_ModifierBaseProcessor_0() {
        if (::ModifierBaseProcessor.jclinitstate[0] != 3) ::jclinit(::ModifierBaseProcessor);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ModifierBaseProcessor();
        return this;
    }
    function staticGet_instance() {
        if (::ModifierBaseProcessor.jclinitstate[0] != 3) {
            ::jclinit(::ModifierBaseProcessor);
            if (!("ModifierBaseProcessor.instance" in ::jstatic)) {
                ::jstatic["ModifierBaseProcessor.instance"] <- null;
                ::jstatic["ModifierBaseProcessor.instance"] <- ::ModifierBaseProcessor().jinit_ModifierBaseProcessor_0();
            }
        }
        return ::jstatic["ModifierBaseProcessor.instance"];
    }
    function staticSet_instance(value) {
        if (::ModifierBaseProcessor.jclinitstate[0] != 3) ::jclinit(::ModifierBaseProcessor);
        ::jstatic["ModifierBaseProcessor.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ModifierBaseProcessor, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ModifierBaseProcessor.staticGet_instance();
    }
    

    function updateColor_5(imageModifierUtil, originalImage, imageToShow, index, basicColor) {
    }
    

    function updateAlpha_5(imageModifierUtil, originalImage, imageToShow, index, alpha) {
    }
}


