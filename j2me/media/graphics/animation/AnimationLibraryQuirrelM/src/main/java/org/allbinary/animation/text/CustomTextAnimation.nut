/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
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

::CustomTextAnimation <- class(::TextAnimation) {
    static jclassname = "CustomTextAnimation";
    static jpackage = "org.allbinary.animation.text";
    static jinterfaces = " TextInterface ";
    fontDebugFactory = null;
    fontSize = 0;
    font = null;
    lastText = null;
    hasChanged = false;
    textWidth = 0;

    function initFields_CustomTextAnimation() {
        this.fontDebugFactory = ::FontDebugFactory.getInstance_0();
        ;
        ;
        this.lastText = ::StringUtil.getInstance_0().INIT_STRING;
        this.hasChanged = true;
        this.textWidth = 0;
    }
    

    function jinit_CustomTextAnimation_3(text, fontSize, animationBehavior) {
        ::TextAnimation.jinit_TextAnimation_2.call(this, text, animationBehavior);
        this.initFields_CustomTextAnimation();
        this.fontSize = fontSize;
        this.font = ::Font.getFont_3(::Font.staticGet_FACE_SYSTEM(), ::Font.staticGet_STYLE_PLAIN(), fontSize);
        return this;
    }
    

    function paintXY_3(graphics, x, y) {
        this.myFontProcessor.process_1(graphics);
        local existingFont = graphics.getFont_0();
        this.fontDebugFactory.setFont_2(this.font, graphics);
        ::TextAnimation.paintXYNoUpdate_3.call(this, graphics, x, y);
        this.fontDebugFactory.setFont_2(existingFont, graphics);
    }
    

    function setScale_2(scaleX, scaleY) {
        if ((scaleX != scaleY)) {
            throw ::RuntimeException().jinit_RuntimeException_0();
        }
        this.hasChanged = true;
        this.font = ::Font.getFont_3(::Font.staticGet_FACE_SYSTEM(), ::Font.staticGet_STYLE_PLAIN(), ::jd2i((::jtofloat(::jtofloat(this.fontSize) * scaleX))));
    }
    

    function setTextWithOnMeasure_2(text, textChangeListener) {
        ::TextAnimation.setTextWithOnMeasure_2.call(this, text, textChangeListener);
    }
    

    function setText_1(text) {
        if ((this.lastText != text)) {
            this.hasChanged = true;
            this.lastText = text;
            ::TextAnimation.setText_1.call(this, text);
        }
    }
    

    function getText_0() {
        return this.lastText;
    }
    

    function getWidth_0() {
        if (this.hasChanged) {
            this.textWidth = this.font.stringWidth_1(this.textArrayP[0]);
            this.hasChanged = false;
        }
        return this.textWidth;
    }
    

    function getFontHeight_0() {
        return this.font.getHeight_0();
    }
}


