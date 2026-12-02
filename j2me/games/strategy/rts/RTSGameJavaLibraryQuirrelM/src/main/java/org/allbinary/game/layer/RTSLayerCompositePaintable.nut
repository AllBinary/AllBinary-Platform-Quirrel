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

::RTSLayerCompositePaintable <- class(::Paintable) {
    static jclassname = "RTSLayerCompositePaintable";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    upgradeCost = null;
    downGradeCost = null;
    UPGRADE = null;
    DOWNGRADE = null;
    upgradableRTSLayerHudPaintable = null;

    function initFields_RTSLayerCompositePaintable() {
        this.upgradeCost = ::StringUtil.getInstance_0().EMPTY_STRING;
        this.downGradeCost = ::StringUtil.getInstance_0().EMPTY_STRING;
        this.UPGRADE = "Up: $";
        this.DOWNGRADE = "Down: $-";
        ;
    }
    

    function jinit_RTSLayerCompositePaintable_1(upgradableRTSLayerHudPaintable) {
        ::Paintable.jinit_Paintable_0.call(this);
        this.initFields_RTSLayerCompositePaintable();
        this.upgradableRTSLayerHudPaintable = upgradableRTSLayerHudPaintable;
        return this;
    }
    

    function update_1(rtsLayer) {
        if (rtsLayer.isUpgradeable_0()) {
            this.setUpgradeCost_1(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.UPGRADE).appendint_1(::jint(rtsLayer.getUpgradeCost_0())), "toString_0"));
        } else {
            this.setUpgradeCost_1(::StringUtil.getInstance_0().EMPTY_STRING);
        }
        if (rtsLayer.isDowngradeable_0()) {
            this.setDownGradeCost_1(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.DOWNGRADE).appendint_1(rtsLayer.getDowngradeCost_0()), "toString_0"));
        } else {
            this.setDownGradeCost_1(::StringUtil.getInstance_0().EMPTY_STRING);
        }
    }
    

    function paint_1(graphics) {
        graphics.drawString_4(this.getDownGradeCost_0(), this.upgradableRTSLayerHudPaintable.textX, this.upgradableRTSLayerHudPaintable.costY1, 0);
        graphics.drawString_4(this.getUpgradeCost_0(), this.upgradableRTSLayerHudPaintable.textX, this.upgradableRTSLayerHudPaintable.costY, 0);
    }
    

    function setUpgradeCost_1(upgradeCost) {
        this.upgradeCost = upgradeCost;
    }
    

    function getUpgradeCost_0() {
        return this.upgradeCost;
    }
    

    function setDownGradeCost_1(downGradeCost) {
        this.downGradeCost = downGradeCost;
    }
    

    function getDownGradeCost_0() {
        return this.downGradeCost;
    }
}


