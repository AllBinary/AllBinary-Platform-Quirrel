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
// package org.allbinary.game.displayable.canvas

::BufferedGameCanvasPaintHelper <- class(::ProcessPaintable) {
    static jclassname = "BufferedGameCanvasPaintHelper";
    static jpackage = "org.allbinary.game.displayable.canvas";
    static jinterfaces = " ";
    gameCanvas = null;
    offScreenImage = null;
    previousImage = null;
    circularIndexUtil = null;
    drawCircularIndexUtil = null;
    anchor = 0;

    function initFields_BufferedGameCanvasPaintHelper() {
        this.gameCanvas = ::NullCanvas.staticGet_NULL_CANVAS();
        this.offScreenImage = ::jnewarray(::BufferedGameCanvasPaintHelper.staticGet_MAX_IMAGES(), null);
        this.previousImage = ::NullImage.staticGet_NULL_IMAGE();
        this.circularIndexUtil = ::CircularIndexUtil.createInstance_1(::BufferedGameCanvasPaintHelper.staticGet_MAX_IMAGES());
        this.drawCircularIndexUtil = ::CircularIndexUtil.createInstanceAt_2(::jint(::BufferedGameCanvasPaintHelper.staticGet_MAX_IMAGES() - 1), ::BufferedGameCanvasPaintHelper.staticGet_MAX_IMAGES());
        this.anchor = ::Anchor.staticGet_TOP_LEFT();
    }
    function staticGet_MAX_IMAGES() {
        if (!("BufferedGameCanvasPaintHelper.MAX_IMAGES" in ::jstatic)) {
            ::jstatic["BufferedGameCanvasPaintHelper.MAX_IMAGES"] <- 0;
            ::jstatic["BufferedGameCanvasPaintHelper.MAX_IMAGES"] <- 4;
        }
        return ::jstatic["BufferedGameCanvasPaintHelper.MAX_IMAGES"];
    }
    function staticSet_MAX_IMAGES(value) {
        ::jstatic["BufferedGameCanvasPaintHelper.MAX_IMAGES"] <- value;
        return value;
    };
    

    function jinit_BufferedGameCanvasPaintHelper_1(gameCanvas) {
        ::ProcessPaintable.jinit_ProcessPaintable_0.call(this);
        this.initFields_BufferedGameCanvasPaintHelper();
        throw ::Exception().jinit_Exception_1("No Longer Used");
        return this;
    }
    

    function process_0() {
        local myCanvas = (this.gameCanvas);
        myCanvas.draw_1_jGraphics_(this.offScreenImage[this.circularIndexUtil.getIndex_0()].getGraphics_0());
        this.circularIndexUtil.next_0();
        this.drawCircularIndexUtil.next_0();
    }
    

    function paint_1(graphics) {
        this.previousImage = this.offScreenImage[this.drawCircularIndexUtil.getIndex_0()];
        graphics.drawImage_4(this.previousImage, 0, 0, this.anchor);
    }
}


