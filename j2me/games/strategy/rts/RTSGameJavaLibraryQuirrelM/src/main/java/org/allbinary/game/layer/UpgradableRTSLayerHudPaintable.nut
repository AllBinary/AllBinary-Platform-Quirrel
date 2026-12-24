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

::UpgradableRTSLayerHudPaintable <- class(::SelectionHudPaintable) {
    static jclassname = "UpgradableRTSLayerHudPaintable";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    static jclinitstate = [0, "UpgradableRTSLayerHudPaintable"];
    PERCENT = null;
    rtsLayer = null;
    costY = 0;
    costY1 = 0;
    percentCompleteX2 = 0;
    rtsLayerCompositePaintableLateInit = null;
    charHeight = 0;
    charWidth = 0;
    percentComplete = 0;
    percentCompleteX = 0;
    percentCompleteArray = null;
    currentTotalDigits = 0;

    function initFields_UpgradableRTSLayerHudPaintable() {
        this.PERCENT = "%";
        this.rtsLayer = ::CollidableDestroyableDamageableLayer.getNullInstance_0();
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        this.percentCompleteArray = ::CharArrayFactory.getInstance_0().getZeroCharArray_0();
        ;
    }
    function staticGet_instance() {
        if (::UpgradableRTSLayerHudPaintable.jclinitstate[0] != 3) {
            ::jclinit(::UpgradableRTSLayerHudPaintable);
            if (!("UpgradableRTSLayerHudPaintable.instance" in ::jstatic)) {
                ::jstatic["UpgradableRTSLayerHudPaintable.instance"] <- null;
                ::jstatic["UpgradableRTSLayerHudPaintable.instance"] <- ::UpgradableRTSLayerHudPaintable().jinit_UpgradableRTSLayerHudPaintable_0();
            }
        }
        return ::jstatic["UpgradableRTSLayerHudPaintable.instance"];
    }
    function staticSet_instance(value) {
        if (::UpgradableRTSLayerHudPaintable.jclinitstate[0] != 3) ::jclinit(::UpgradableRTSLayerHudPaintable);
        ::jstatic["UpgradableRTSLayerHudPaintable.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::UpgradableRTSLayerHudPaintable, ["instance"]);
    }
    

    function getInstance_0() {
        return ::UpgradableRTSLayerHudPaintable.staticGet_instance();
    }
    

    function jinit_UpgradableRTSLayerHudPaintable_0() {
        if (::UpgradableRTSLayerHudPaintable.jclinitstate[0] != 3) ::jclinit(::UpgradableRTSLayerHudPaintable);
        ::SelectionHudPaintable.jinit_SelectionHudPaintable_0.call(this);
        this.initFields_UpgradableRTSLayerHudPaintable();
        return this;
    }
    

    function updateMeasurement_1(graphics) {
        ::SelectionHudPaintable.updateMeasurement_1.call(this, graphics);
        local font = graphics.getFont_0();
        this.charHeight = font.getHeight_0();
        this.charWidth = ::MyFontProcessor.defaultCharWidth_1(font);
    }
    

    function update_0() {
        ::SelectionHudPaintable.update_0.call(this);
        local commonButtons = ::CommonButtons.getInstance_0();
        this.costY = ((this.y + commonButtons.STANDARD_BUTTON_SIZE));
        this.costY1 = (((this.y + commonButtons.STANDARD_BUTTON_SIZE) - this.charHeight));
        this.percentCompleteX2 = ((this.imageX + commonButtons.STANDARD_BUTTON_SIZE) - this.charWidth);
        local displayInfoSingleton = ::DisplayInfoSingleton.getInstance_0();
        if ((displayInfoSingleton.getLastWidth_0() > 320)) {
            this.rtsLayerCompositePaintableLateInit = ::UpgradableWideRTSLayerPaintable().jinit_UpgradableWideRTSLayerPaintable_1(this);
        } else {
            this.rtsLayerCompositePaintableLateInit = ::RTSLayerCompositePaintable().jinit_RTSLayerCompositePaintable_1(this);
        }
    }
    

    function updateSelectionInfo_0() {
        local rtsLayer = this.getRtsLayer_0();
        this.rtsLayerCompositePaintableLateInit.update_1(rtsLayer);
        this.setAnimationInterface_1(rtsLayer.getVerticleBuildAnimationInterface_0());
        this.setName_1(::jcall(rtsLayer, "getName_0"));
    }
    

    function updateInfo_0() {
        local rtsLayer = this.getRtsLayer_0();
        this.percentComplete = rtsLayer.getPercentComplete_0();
        if ((this.percentComplete < 10)) {
            this.percentCompleteX = 32;
        } else if ((this.percentComplete < 100)) {
            this.percentCompleteX = 24;
        } else {
            this.percentCompleteX = 16;
        }
        this.percentCompleteArray = this.getPrimitiveLongUtil_0().getCharArray_1(this.percentComplete);
        this.currentTotalDigits = this.getPrimitiveLongUtil_0().getCurrentTotalDigits_0();
    }
    

    function paint_1(graphics) {
        ::SelectionHudPaintable.paint_1.call(this, graphics);
        this.rtsLayerCompositePaintableLateInit.paint_1(graphics);
        graphics.drawChars_6(this.percentCompleteArray, 0, this.currentTotalDigits, (this.imageX + this.percentCompleteX), this.costY, 0);
        graphics.drawString_4(this.PERCENT, this.percentCompleteX2, this.costY, 0);
        this.getAnimationInterface_0().paintXY_3(graphics, this.imageX, this.y);
    }
    

    function setRtsLayer_1(rtsLayer) {
        this.rtsLayer = rtsLayer;
    }
    

    function getRtsLayer_0() {
        return this.rtsLayer;
    }
}


