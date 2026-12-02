/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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

::TechnologyRTSInterfaceImageItem <- class(::ABCustomImageItem) {
    static jclassname = "TechnologyRTSInterfaceImageItem";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " UpdateMyFontInterface ";
    rtsInterface = null;
    primitiveLongUtil = null;
    LEVEL = null;
    COST = null;
    DOLLAR = null;
    myFontProcessor = null;
    costString = null;
    costLength = 0;
    levelString = null;
    levelLength = 0;
    adjustedCostLabelY = 0;
    adjustedCostX = 0;
    adjustedCostY = 0;
    adjustedLevelX = 0;
    adjustedLevelY = 0;

    function initFields_TechnologyRTSInterfaceImageItem() {
        ;
        this.primitiveLongUtil = ::PrimitiveLongUtil.createPowerOfTen_1(10000);
        this.LEVEL = "Level";
        this.COST = "Cost";
        this.DOLLAR = "$";
        this.myFontProcessor = ::UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this);
        this.costString = ::CharArrayFactory.getInstance_0().getZeroCharArray_0();
        this.costLength = 0;
        this.levelString = ::CharArrayFactory.getInstance_0().getZeroCharArray_0();
        this.levelLength = 0;
        this.adjustedCostLabelY = 0;
        this.adjustedCostX = 0;
        this.adjustedCostY = 0;
        this.adjustedLevelX = 0;
        this.adjustedLevelY = 0;
    }
    

    function jinit_TechnologyRTSInterfaceImageItem_6(label, img, layout, altText, basicColor, rtsInterface) {
        ::ABCustomImageItem.jinit_ABCustomImageItem_6.call(this, label, img, layout, altText, basicColor, 0);
        this.initFields_TechnologyRTSInterfaceImageItem();
        this.rtsInterface = rtsInterface;
        this.update_0();
        return this;
    }
    

    function updateMeasurement_1(graphics) {
        local font = graphics.getFont_0();
        local fontHeight = font.getHeight_0();
        local imageHeight = 0;
        local image = this.getImage_0();
        if ((image != ::NullImage.staticGet_NULL_IMAGE())) {
            imageHeight = image.getHeight_0();
        }
        this.adjustedCostLabelY = ((-this.yOffset + imageHeight) - (::jint(3 * fontHeight)));
        this.adjustedCostY = ((-this.yOffset + imageHeight) - (::jint(2 * fontHeight)));
        this.adjustedCostX = ::jint(2 + (::jint(::jcall(this.DOLLAR, "length_0") * (::jint(fontHeight - 1)))));
        this.adjustedLevelY = ((-this.yOffset + imageHeight) - fontHeight);
        this.adjustedLevelX = ::jint(2 + (::jint(::jcall(this.LEVEL, "length_0") * (::jint(fontHeight - 1)))));
        this.myFontProcessor = ::MyFontProcessor.getInstance_0();
    }
    

    function getRtsInterface_0() {
        return this.rtsInterface;
    }
    

    function update_0() {
        this.costString = this.primitiveLongUtil.getCharArray_1(this.getRtsInterface_0().getUpgradeCost_0());
        this.levelString = this.primitiveLongUtil.getCharArray_1(this.getRtsInterface_0().getLevel_0());
    }
    

    function paintXY_3(graphics, x, y) {
        this.myFontProcessor.process_1(graphics);
        ::ABCustomImageItem.paintXY_3.call(this, graphics, x, y);
        local xa = ::jint(x + 2);
        graphics.drawString_4(this.COST, xa, ::jint(y + this.adjustedCostLabelY), 0);
        graphics.drawString_4(this.DOLLAR, xa, ::jint(y + this.adjustedCostY), 0);
        graphics.drawChars_6(this.costString, 0, this.costLength, ::jint(x + this.adjustedCostX), ::jint(y + this.adjustedCostY), 0);
        graphics.drawString_4(this.LEVEL, xa, ::jint(y + this.adjustedLevelY), 0);
        graphics.drawChars_6(this.levelString, 0, this.levelLength, ::jint(x + this.adjustedLevelX), ::jint(y + this.adjustedLevelY), 0);
    }
}


