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

::BasicPaintablesCanvas <- class(::GameCommandCanvas) {
    static jclassname = "BasicPaintablesCanvas";
    static jpackage = "org.allbinary.game.displayable.canvas";
    static jinterfaces = " ";
    paintableArray = null;
    colorFillPaintable = null;

    function initFields_BasicPaintablesCanvas() {
        ;
        ;
    }
    

    function jinit_BasicPaintablesCanvas_4(cmdListener, name, allBinaryGameLayerManager, paintableArray) {
        ::GameCommandCanvas.jinit_GameCommandCanvas_4.call(this, cmdListener, name, allBinaryGameLayerManager.getBackgroundBasicColor_0(), allBinaryGameLayerManager.getForegroundBasicColor_0());
        this.initFields_BasicPaintablesCanvas();
        this.paintableArray = paintableArray;
        this.colorFillPaintable = ::ColorFillPaintableFactory.getInstance_0().getInstance_2(allBinaryGameLayerManager.getBackgroundBasicColor_0(), false);
        return this;
    }
    

    function paint_1(graphics) {
        this.colorFillPaintable.paint_1(graphics);
        graphics.setColor_1(this.foregroundColor);
        for (local index = ::jint(this.paintableArray.len() - 1); (index >= 0); index--) {
            this.paintableArray[index].paint_1(graphics);
        }
        ::GameCommandCanvas.paint_1.call(this, graphics);
    }
}


