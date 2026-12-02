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

::SetColorProcessor <- class(::ModifierBaseProcessor) {
    static jclassname = "SetColorProcessor";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " ";

    function initFields_SetColorProcessor() {
    }

    function jinit_SetColorProcessor_0() {
        ::ModifierBaseProcessor.jinit_ModifierBaseProcessor_0.call(this);
        this.initFields_SetColorProcessor();
        return this;
    }
    function staticGet_instanceC() {
        if (!("SetColorProcessor.instanceC" in ::jstatic)) {
            ::jstatic["SetColorProcessor.instanceC"] <- null;
            ::jstatic["SetColorProcessor.instanceC"] <- ::SetColorProcessor().jinit_SetColorProcessor_0();
        }
        return ::jstatic["SetColorProcessor.instanceC"];
    }
    function staticSet_instanceC(value) {
        ::jstatic["SetColorProcessor.instanceC"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::SetColorProcessor.staticGet_instanceC();
    }
    

    function updateColor_5(imageModifierUtil, originalImage, imageToShow, index, basicColor) {
        imageModifierUtil.setColor_4(originalImage, imageToShow, index, basicColor);
    }
}


