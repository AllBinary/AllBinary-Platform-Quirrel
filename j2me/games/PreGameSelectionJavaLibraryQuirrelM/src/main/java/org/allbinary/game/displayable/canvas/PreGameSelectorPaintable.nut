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

::PreGameSelectorPaintable <- class(::InitUpdatePaintable) {
    static jclassname = "PreGameSelectorPaintable";
    static jpackage = "org.allbinary.game.displayable.canvas";
    static jinterfaces = " ";
    title = null;
    canvasDrawLineString = null;
    preGameScrollSelectionForm = null;

    function initFields_PreGameSelectorPaintable() {
        ;
        ;
        ;
    }
    

    function jinit_PreGameSelectorPaintable_2(title, preGameScrollSelectionForm) {
        ::InitUpdatePaintable.jinit_InitUpdatePaintable_0.call(this);
        this.initFields_PreGameSelectorPaintable();
        this.title = title;
        local displayInfo = ::DisplayInfoSingleton.getInstance_0();
        this.canvasDrawLineString = ::CanvasDrawLineString().jinit_CanvasDrawLineString_2(displayInfo.getLastHalfWidth_0(), 0);
        this.preGameScrollSelectionForm = preGameScrollSelectionForm;
        return this;
    }
    

    function update_0() {
        local displayInfo = ::DisplayInfoSingleton.getInstance_0();
        this.canvasDrawLineString = ::CanvasDrawLineString().jinit_CanvasDrawLineString_2(displayInfo.getLastHalfWidth_0(), 0);
    }
    

    function paint_1(graphics) {
        graphics.setColor_1(::jcall(::BasicColorFactory.getInstance_0().WHITE, "intValue_0"));
        this.canvasDrawLineString.paint_3(graphics, this.title, 0);
        this.getPreGameSelectionForm_0().paint_1(graphics);
    }
    

    function getPreGameSelectionForm_0() {
        return this.preGameScrollSelectionForm;
    }
}


