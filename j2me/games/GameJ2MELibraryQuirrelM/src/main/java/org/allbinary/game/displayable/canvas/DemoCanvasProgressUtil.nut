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

::DemoCanvasProgressUtil <- class(::JObject) {
    static jclassname = "DemoCanvasProgressUtil";
    static jpackage = "org.allbinary.game.displayable.canvas";
    static jinterfaces = " ";

    function initFields_DemoCanvasProgressUtil() {
    }

    function jinit_DemoCanvasProgressUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_DemoCanvasProgressUtil();
        return this;
    }
    

    function showProgress_1(demoCanvas) {
        ::DemoCanvasProgressUtil.showProgressOptionallyInTheBackground_2(demoCanvas, false);
    }
    

    function showProgressOptionallyInTheBackground_2(demoCanvas, background) {
        local progressCanvas = ::ProgressCanvasFactory.getInstance_0();
        progressCanvas.startBackground_1(background);
        local paintableArray = ::jnewarray(2, null);
        paintableArray[0] = progressCanvas;
        paintableArray[1] = demoCanvas.getDefaultPaintableInterface_0();
        demoCanvas.setDefaultPaintableInterface_1(::PaintableComposite().jinit_PaintableComposite_1(paintableArray));
        demoCanvas.setPaintableInterface_1(demoCanvas.getDefaultPaintableInterface_0());
    }
}


