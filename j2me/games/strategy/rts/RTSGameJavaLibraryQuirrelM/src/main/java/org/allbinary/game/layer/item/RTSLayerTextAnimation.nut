/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
// package org.allbinary.game.layer.item

::RTSLayerTextAnimation <- class(::Animation) {
    static jclassname = "RTSLayerTextAnimation";
    static jpackage = "org.allbinary.game.layer.item";
    static jinterfaces = " UpdateMyFontInterface ";
    image = null;
    text = null;
    myFontProcessor = null;
    fontHeight = 0;

    function initFields_RTSLayerTextAnimation() {
        ;
        ;
        this.myFontProcessor = ::UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this);
        this.fontHeight = 0;
    }
    

    function jinit_RTSLayerTextAnimation_2(text, image) {
        ::Animation.jinit_Animation_0.call(this);
        this.initFields_RTSLayerTextAnimation();
        this.text = text;
        this.image = image;
        return this;
    }
    

    function updateMeasurement_1(graphics) {
        local font = graphics.getFont_0();
        this.fontHeight = font.getHeight_0();
        this.myFontProcessor = ::MyFontProcessor.getInstance_0();
    }
    

    function paintXY_3(graphics, x, y) {
        this.myFontProcessor.process_1(graphics);
        ::Animation.paintXY_3.call(this, graphics, x, y);
        local adjustedCostY = ::jint(this.image.getHeight_0() - this.fontHeight);
        graphics.drawString_4(this.text, x, ::jint(y + adjustedCostY), 0);
    }
}


