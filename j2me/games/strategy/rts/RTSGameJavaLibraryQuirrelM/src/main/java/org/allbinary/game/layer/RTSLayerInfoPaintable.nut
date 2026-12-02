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

::RTSLayerInfoPaintable <- class(::InitUpdatePaintable) {
    static jclassname = "RTSLayerInfoPaintable";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    initUpdatePaintable = null;

    function initFields_RTSLayerInfoPaintable() {
        this.initUpdatePaintable = ::NullInitUpdatePaintable.getInstance_0();
    }
    

    function jinit_RTSLayerInfoPaintable_0() {
        ::InitUpdatePaintable.jinit_InitUpdatePaintable_0.call(this);
        this.initFields_RTSLayerInfoPaintable();
        return this;
    }
    

    function update_0() {
        this.initUpdatePaintable.update_0();
    }
    

    function paint_1(graphics) {
        this.initUpdatePaintable.paint_1(graphics);
    }
    

    function updateRTSLayerInfoInit_1(hudPaintable) {
        this.initUpdatePaintable = hudPaintable;
    }
    

    function updateRTSLayerInfoSelection_1(hudPaintable) {
        hudPaintable.updateSelectionInfo_0();
        this.initUpdatePaintable = hudPaintable;
    }
}


