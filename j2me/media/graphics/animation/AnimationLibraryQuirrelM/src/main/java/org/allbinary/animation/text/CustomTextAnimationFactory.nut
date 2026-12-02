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

::CustomTextAnimationFactory <- class(::JObject) {
    static jclassname = "CustomTextAnimationFactory";
    static jpackage = "org.allbinary.animation.text";
    static jinterfaces = " AnimationInterfaceFactoryInterface ";
    logUtil = null;
    animationBehaviorFactory = null;
    basicColor = null;
    text = null;
    initScaleHeight = 0;
    dx = 0;
    dy = 0;
    font = null;
    scaleProperties = null;

    function initFields_CustomTextAnimationFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        this.basicColor = ::BasicColorFactory.getInstance_0().BLACK;
        ;
        ;
        this.dx = 0;
        this.dy = 0;
        ;
        ;
    }
    

    function createDXY_5(text, fontSize, dx, dy, animationBehaviorFactory) {
        local customTextAnimationFactory = ::CustomTextAnimationFactory().jinit_CustomTextAnimationFactory_3(text, fontSize, animationBehaviorFactory);
        customTextAnimationFactory.dx = dx;
        customTextAnimationFactory.dy = dy;
        return customTextAnimationFactory;
    }
    

    function jinit_CustomTextAnimationFactory_3(text, fontSize, animationBehaviorFactory) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CustomTextAnimationFactory();
        this.scaleProperties = ::ScaleProperties().jinit_ScaleProperties_0();
        this.text = text;
        this.scaleProperties.scaleHeight = ::jint(fontSize - (::jint(fontSize / 4)));
        this.initScaleHeight = this.scaleProperties.scaleHeight;
        this.animationBehaviorFactory = animationBehaviorFactory;
        this.font = ::Font.getFont_3(::Font.staticGet_FACE_SYSTEM(), ::Font.staticGet_STYLE_PLAIN(), this.initScaleHeight);
        return this;
    }
    

    function getInstance_1(instanceId) {
        local customTextAnimation = null;
        if (((this.dx != 0) || (this.dy != 0))) {
            customTextAnimation = ::AdjustCustomTextAnimation().jinit_AdjustCustomTextAnimation_5(this.text, this.scaleProperties.scaleHeight, this.dx, this.dy, this.animationBehaviorFactory.getOrCreateInstance_0());
        } else {
            customTextAnimation = ::CustomTextAnimation().jinit_CustomTextAnimation_3(this.text, this.scaleProperties.scaleHeight, this.animationBehaviorFactory.getOrCreateInstance_0());
        }
        customTextAnimation.setBasicColorP_1(this.basicColor);
        return customTextAnimation;
    }
    

    function setInitialScale_1(scaleProperties) {
    }
    

    function getWidth_0() {
        return this.font.stringWidth_1(this.text);
    }
    

    function getHeight_0() {
        return this.font.getHeight_0();
    }
}


