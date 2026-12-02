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
// package org.allbinary.animation.text

::CustomTextBoxIndexedAnimationFactory <- class(::JObject) {
    static jclassname = "CustomTextBoxIndexedAnimationFactory";
    static jpackage = "org.allbinary.animation.text";
    static jinterfaces = " AnimationInterfaceFactoryInterface ";
    logUtil = null;
    scaleProperties = null;
    maxLength = 0;

    function initFields_CustomTextBoxIndexedAnimationFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        ;
    }
    

    function jinit_CustomTextBoxIndexedAnimationFactory_2(fontSize, maxLength) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CustomTextBoxIndexedAnimationFactory();
        this.scaleProperties = ::ScaleProperties().jinit_ScaleProperties_0();
        this.scaleProperties.scaleHeight = fontSize;
        this.maxLength = maxLength;
        return this;
    }
    

    function getInstance_1(instanceId) {
        local abToGBUtil = ::ABToGBUtil.getInstance_0();
        local abCanvas = abToGBUtil.abCanvas;
        local font = ::Font.getFont_3(::Font.staticGet_FACE_SYSTEM(), ::Font.staticGet_STYLE_PLAIN(), this.scaleProperties.scaleHeight);
        local customTextBox = ::CustomTextBox2().jinit_CustomTextBox2_8(abCanvas.getCustomCommandListener_0(), ::StringUtil.getInstance_0().EMPTY_STRING, ::StringUtil.getInstance_0().EMPTY_STRING, this.maxLength, ::TextField.staticGet_ANY(), font, abCanvas.getLayerManager_0().getBackgroundBasicColor_0(), abCanvas.getLayerManager_0().getForegroundBasicColor_0());
        return ::CustomTextBoxIndexedAnimation().jinit_CustomTextBoxIndexedAnimation_1(customTextBox);
    }
    

    function setInitialScale_1(scaleProperties) {
        local fontSize = this.scaleProperties.scaleHeight;
        this.scaleProperties = scaleProperties;
        if ((this.scaleProperties.scaleHeight < 6)) {
            this.scaleProperties.scaleHeight = fontSize;
        }
    }
}


