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
// package org.allbinary.game.layer

::AllBinaryGameLayer <- class(::AllBinaryLayer) {
    static jclassname = "AllBinaryGameLayer";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ViewPositionEventListenerInterface OpenGLSurfaceChangedInterface ";
    commonStrings = null;
    basicSetColorUtil = null;
    RED = null;
    paintable = null;
    gameKeyEventList = null;

    function initFields_AllBinaryGameLayer() {
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.basicSetColorUtil = ::BasicColorSetUtil.getInstance_0();
        this.RED = ::BasicColorFactory.getInstance_0().RED;
        this.paintable = ::AllBinaryGameLayer.createPaintable_0();
        this.gameKeyEventList = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }
    

    function createPaintable_0() {
        if (::SWTUtil.staticGet_isSWT()) {
            return ::SWTBlackPaintable().jinit_SWTBlackPaintable_0();
        }
        return ::NullPaintable.getInstance_0();
    }
    

    function jinit_AllBinaryGameLayer_3(name, layerInfo, viewPosition) {
        ::AllBinaryLayer.jinit_AllBinaryLayer_3.call(this, name, layerInfo, viewPosition);
        this.initFields_AllBinaryGameLayer();
        return this;
    }
    

    function set_1(gl) {
        throw ::Exception().jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED);
    }
    

    function move_0() {
    }
    

    function getGameKeyEventList_0() {
        return this.gameKeyEventList;
    }
    

    function processInput_1(allBinaryLayerManager) {
        throw ::Exception().jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED);
    }
    

    function processTick_1(allBinaryLayerManager) {
        throw ::Exception().jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED);
    }
    

    function onEvent_1(eventObject) {
        ::ForcedLogUtil.log_2(::EventStrings.getInstance_0().PERFORMANCE_MESSAGE, this);
    }
    

    function onViewPositionChangeEvent_0() {
        this.onChangeEvent_1(this.viewPositionEvent);
    }
    

    function onChangeEvent_1(layerManagerEvent) {
        if (::GameLayerUtil.isOnScreen_1(this)) {
            this.setVisible_1(true);
        } else {
            this.setVisible_1(false);
        }
    }
    

    function paintFirst_1(graphics) {
        this.paintable.paint_1(graphics);
    }
    

    function paintDebug_1(graphics) {
        local viewPosition = this.getViewPosition_0();
        local viewX = viewPosition.getX_0();
        local viewY = viewPosition.getY_0();
        this.basicSetColorUtil.setBasicColorP_2(graphics, this.RED);
        graphics.drawRect_4(viewX, viewY, this.getWidth_0(), this.getHeight_0());
    }
    

    function setWidth_1(width) {
        ::AllBinaryLayer.setLayerWidth_1.call(this, width);
        this.setHalfWidth_1((width >> (1 & 31)));
    }
    

    function setHeight_1(height) {
        ::AllBinaryLayer.setLayerHeight_1.call(this, height);
        this.setHalfHeight_1((height >> (1 & 31)));
    }
}


