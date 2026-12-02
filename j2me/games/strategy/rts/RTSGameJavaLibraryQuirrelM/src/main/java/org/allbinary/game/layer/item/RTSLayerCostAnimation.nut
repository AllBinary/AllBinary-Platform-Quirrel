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

::RTSLayerCostAnimation <- class(::Animation) {
    static jclassname = "RTSLayerCostAnimation";
    static jpackage = "org.allbinary.game.layer.item";
    static jinterfaces = " TechEventListenerInterface UpdateMyFontInterface ";
    logUtil = null;
    primitiveLongUtil = null;
    DOLLAR = null;
    image = null;
    layerInterfaceFactoryInterface = null;
    myFontProcessor = null;
    costString = null;
    len = 0;
    adjustedCostX = 0;
    fontHeight = 0;

    function initFields_RTSLayerCostAnimation() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.primitiveLongUtil = ::PrimitiveLongUtil.createPowerOfTen_1(10000);
        this.DOLLAR = "$";
        ;
        ;
        this.myFontProcessor = ::UpdateMyFontProcessor().jinit_UpdateMyFontProcessor_1(this);
        this.costString = ::NullUtil.getInstance_0().NULL_CHAR_ARRAY;
        this.len = 0;
        this.adjustedCostX = 0;
        this.fontHeight = 0;
    }
    

    function jinit_RTSLayerCostAnimation_2(image, layerInterfaceFactoryInterface) {
        ::Animation.jinit_Animation_0.call(this);
        this.initFields_RTSLayerCostAnimation();
        this.image = image;
        this.layerInterfaceFactoryInterface = layerInterfaceFactoryInterface;
        this.update_0();
        return this;
    }
    

    function updateMeasurement_1(graphics) {
        local font = graphics.getFont_0();
        this.fontHeight = font.getHeight_0();
        this.adjustedCostX = font.stringWidth_1(this.DOLLAR);
        this.myFontProcessor = ::MyFontProcessor.getInstance_0();
    }
    

    function onEvent_1(event) {
        ::ForcedLogUtil.log_2(::EventStrings.getInstance_0().PERFORMANCE_MESSAGE, this);
    }
    

    function onTechEvent_1(event) {
        try {
            this.update_0();
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.put_4(commonStrings.EXCEPTION, this, "onTechEvent", e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function update_0() {
        this.len = 0;
        this.costString = this.primitiveLongUtil.getCharArray_1(this.layerInterfaceFactoryInterface.getCost_0());
        this.len = this.primitiveLongUtil.getCurrentTotalDigits_0();
    }
    

    function paintXY_3(graphics, x, y) {
        this.myFontProcessor.process_1(graphics);
        ::Animation.paintXY_3.call(this, graphics, x, y);
        local adjustedCostY = ::jint(this.image.getHeight_0() - this.fontHeight);
        local xa = ::jint(x + 2);
        graphics.drawString_4(this.DOLLAR, xa, ::jint(y + adjustedCostY), 0);
        graphics.drawChars_6(this.costString, 0, this.len, ::jint(x + this.adjustedCostX), ::jint(y + adjustedCostY), 0);
    }
}


