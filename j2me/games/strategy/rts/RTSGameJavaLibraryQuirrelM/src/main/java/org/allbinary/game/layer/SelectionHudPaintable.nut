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
// package org.allbinary.game.layer

::SelectionHudPaintable <- class(::InitUpdatePaintable) {
    static jclassname = "SelectionHudPaintable";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " UpdateMyFontInterface ";
    y = 0;
    primitiveLongUtil = null;
    updateMyFontProcessor = null;
    myFontProcessor = null;
    x = 0;
    textX = 0;
    imageX = 0;
    basicColor = null;
    color = 0;
    width = 0;
    height = 0;
    name = null;
    animationInterface = null;
    backgroundColor = 0;

    function initFields_SelectionHudPaintable() {
        this.y = ::jint(::CommonButtons.getInstance_0().STANDARD_BUTTON_SIZE + 17);
        ;
        this.updateMyFontProcessor = ::UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this);
        this.myFontProcessor = this.updateMyFontProcessor;
        this.x = 0;
        this.textX = 0;
        this.imageX = 0;
        this.basicColor = ::BasicColorFactory.getInstance_0().BLACK;
        this.color = 0;
        this.width = 0;
        this.height = 0;
        this.name = ::StringUtil.getInstance_0().EMPTY_STRING;
        this.animationInterface = ::NullAnimationFactory.getFactoryInstance_0().getInstance_1(0);
        this.backgroundColor = ::jcall(::BasicColorFactory.getInstance_0().GREY, "intValue_0");
    }
    

    function jinit_SelectionHudPaintable_0() {
        ::InitUpdatePaintable.jinit_InitUpdatePaintable_0.call(this);
        this.initFields_SelectionHudPaintable();
        this.update_0();
        this.primitiveLongUtil = ::PrimitiveLongUtil.createPowerOfTen_1(10000);
        return this;
    }
    

    function updateMeasurement_1(graphics) {
        local commonButtons = ::CommonButtons.getInstance_0();
        local font = graphics.getFont_0();
        this.setHeight_1((commonButtons.STANDARD_BUTTON_SIZE + font.getHeight_0()));
        this.myFontProcessor = ::MyFontProcessor.getInstance_0();
    }
    

    function update_0() {
        local commonButtons = ::CommonButtons.getInstance_0();
        local touchButtonLocationHelper = ::TouchButtonLocationHelper().jinit_TouchButtonLocationHelper_0();
        local displayInfoSingleton = ::DisplayInfoSingleton.getInstance_0();
        this.x = ::jint(commonButtons.STANDARD_BUTTON_SIZE + touchButtonLocationHelper.getColumnsRemainderHalf_0());
        this.textX = ::jint(this.getX_0() + 4);
        this.width = ::jint(displayInfoSingleton.getLastWidth_0() - ::jint(this.getX_0() * 2));
        this.imageX = ::jint(::jint(this.getWidth_0() + touchButtonLocationHelper.getColumnsRemainderHalf_0()) - 10);
        this.myFontProcessor = this.updateMyFontProcessor;
    }
    

    function updateSelectionInfo_0() {
    }
    

    function updateInfo_0() {
    }
    

    function getPrimitiveLongUtil_0() {
        return this.primitiveLongUtil;
    }
    

    function setAnimationInterface_1(animationInterface) {
        this.animationInterface = animationInterface;
    }
    

    function getAnimationInterface_0() {
        return this.animationInterface;
    }
    

    function setName_1(name) {
        this.name = name;
    }
    

    function getName_0() {
        return this.name;
    }
    

    function setBasicColorP_1(basicColor) {
        this.basicColor = basicColor;
        this.setColor_1(::jcall(basicColor, "intValue_0"));
    }
    

    function getBasicColorP_0() {
        return this.basicColor;
    }
    

    function setColor_1(color) {
        this.color = color;
    }
    

    function getColor_0() {
        return this.color;
    }
    

    function getWidth_0() {
        return this.width;
    }
    

    function setHeight_1(height) {
        this.height = height;
    }
    

    function getHeight_0() {
        return this.height;
    }
    

    function getX_0() {
        return this.x;
    }
    

    function paint_1(graphics) {
        this.myFontProcessor.process_1(graphics);
        graphics.setColor_1(this.backgroundColor);
        graphics.drawRect_4(this.getX_0(), this.y, this.getWidth_0(), this.getHeight_0());
        graphics.setColor_1(this.getColor_0());
        graphics.drawString_4(this.getName_0(), this.textX, this.y, 0);
    }
}


