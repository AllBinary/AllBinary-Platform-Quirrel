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

::CustomTextBoxIndexedAnimation <- class(::IndexedAnimation) {
    static jclassname = "CustomTextBoxIndexedAnimation";
    static jpackage = "org.allbinary.animation.text";
    static jinterfaces = " RawKeyEventListener UpdateMyFontInterface TextInterface ";
    customTextBox = null;
    lastText = null;
    hasChanged = false;
    textChangeListener = null;

    function initFields_CustomTextBoxIndexedAnimation() {
        ;
        this.lastText = ::StringUtil.getInstance_0().INIT_STRING;
        this.hasChanged = true;
        this.textChangeListener = ::TextChangeListener.getInstance_0();
    }
    

    function jinit_CustomTextBoxIndexedAnimation_1(customTextBox) {
        ::IndexedAnimation.jinit_IndexedAnimation_1.call(this, ::AnimationBehavior.getInstance_0());
        this.initFields_CustomTextBoxIndexedAnimation();
        this.customTextBox = customTextBox;
        return this;
    }
    

    function setBasicColorP_1(basicColor) {
        this.customTextBox.getTextFieldItem_0().setForegroundBasicColorP_1(basicColor);
    }
    

    function setBackgroundBasicColorP_1(basicColor) {
        this.customTextBox.getTextFieldItem_0().setBackgroundBasicColorP_1(basicColor);
    }
    

    function setTextWithOnMeasure_2(text, textChangeListener) {
        this.setText_1(text);
        this.textChangeListener = textChangeListener;
    }
    

    function updateMeasurement_1(graphics) {
        local font = graphics.getFont_0();
        this.textChangeListener.onMeasure_0();
        this.textChangeListener = ::TextChangeListener.getInstance_0();
    }
    

    function setText_1(text) {
        if ((this.lastText != text)) {
            this.hasChanged = true;
            this.lastText = text;
            this.customTextBox.getTextFieldItem_0().setString_1(text);
        }
    }
    

    function getText_0() {
        return this.customTextBox.getTextFieldItem_0().getString_0();
    }
    

    function onEventRaw_3(keyCode, deviceId, repeated) {
        this.customTextBox.onEventRaw_3(keyCode, deviceId, repeated);
    }
    

    function getFontHeight_0() {
        return this.customTextBox.getTextFieldItem_0().getFontHeight_0();
    }
    

    function paintXY_3(graphics, x, y) {
        this.customTextBox.paintXY_3(graphics, x, y);
    }
    

    function paintThreedXYZ_4(graphics, x, y, z) {
    }
    

    function getWidth_0() {
        return ::IndexedAnimation.getWidth_0.call(this);
    }
}


