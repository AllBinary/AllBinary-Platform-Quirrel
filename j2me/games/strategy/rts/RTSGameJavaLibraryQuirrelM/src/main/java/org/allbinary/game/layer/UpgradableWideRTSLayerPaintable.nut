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

::UpgradableWideRTSLayerPaintable <- class(::RTSLayerCompositePaintable) {
    static jclassname = "UpgradableWideRTSLayerPaintable";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    cost = null;

    function initFields_UpgradableWideRTSLayerPaintable() {
        this.cost = ::StringUtil.getInstance_0().EMPTY_STRING;
    }
    

    function jinit_UpgradableWideRTSLayerPaintable_1(upgradableRTSLayerHudPaintable) {
        ::RTSLayerCompositePaintable.jinit_RTSLayerCompositePaintable_1.call(this, upgradableRTSLayerHudPaintable);
        this.initFields_UpgradableWideRTSLayerPaintable();
        return this;
    }
    

    function update_1(rtsLayer) {
        ::RTSLayerCompositePaintable.update_1.call(this, rtsLayer);
        this.setCost_1(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.getUpgradeCost_0()).append_1(::CommonSeps.getInstance_0().SPACE).append_1(this.getDownGradeCost_0()), "toString_0"));
    }
    

    function paint_1(graphics) {
        graphics.drawString_4(this.getCost_0(), this.upgradableRTSLayerHudPaintable.textX, this.upgradableRTSLayerHudPaintable.costY, 0);
    }
    

    function setCost_1(cost) {
        this.cost = cost;
    }
    

    function getCost_0() {
        return this.cost;
    }
}


