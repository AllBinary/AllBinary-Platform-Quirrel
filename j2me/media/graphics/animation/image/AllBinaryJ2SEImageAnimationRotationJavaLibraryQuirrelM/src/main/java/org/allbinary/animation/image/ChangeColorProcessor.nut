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

::ChangeColorProcessor <- class(::ModifierBaseProcessor) {
    static jclassname = "ChangeColorProcessor";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " ";
    static jclinitstate = [0, "ChangeColorProcessor"];

    function initFields_ChangeColorProcessor() {
    }

    function jinit_ChangeColorProcessor_0() {
        if (::ChangeColorProcessor.jclinitstate[0] != 3) ::jclinit(::ChangeColorProcessor);
        ::ModifierBaseProcessor.jinit_ModifierBaseProcessor_0.call(this);
        this.initFields_ChangeColorProcessor();
        return this;
    }
    function staticGet_instanceC() {
        if (::ChangeColorProcessor.jclinitstate[0] != 3) {
            ::jclinit(::ChangeColorProcessor);
            if (!("ChangeColorProcessor.instanceC" in ::jstatic)) {
                ::jstatic["ChangeColorProcessor.instanceC"] <- null;
                ::jstatic["ChangeColorProcessor.instanceC"] <- ::ChangeColorProcessor().jinit_ChangeColorProcessor_0();
            }
        }
        return ::jstatic["ChangeColorProcessor.instanceC"];
    }
    function staticSet_instanceC(value) {
        if (::ChangeColorProcessor.jclinitstate[0] != 3) ::jclinit(::ChangeColorProcessor);
        ::jstatic["ChangeColorProcessor.instanceC"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ChangeColorProcessor, ["instanceC"]);
    }
    

    function getInstance_0() {
        return ::ChangeColorProcessor.staticGet_instanceC();
    }
    

    function updateColor_5(imageModifierUtil, originalImage, imageToShow, index, basicColor) {
        imageModifierUtil.changeColor_4(originalImage, imageToShow, index, basicColor);
    }
}


