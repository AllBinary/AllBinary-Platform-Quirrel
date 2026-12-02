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

::GameCanvasNonBotPaintable <- class(::Paintable) {
    static jclassname = "GameCanvasNonBotPaintable";
    static jpackage = "org.allbinary.game.displayable.canvas";
    static jinterfaces = " ";
    gameCanvas = null;

    function initFields_GameCanvasNonBotPaintable() {
        ;
    }
    

    function jinit_GameCanvasNonBotPaintable_1(gameCanvas) {
        ::Paintable.jinit_Paintable_0.call(this);
        this.initFields_GameCanvasNonBotPaintable();
        this.gameCanvas = gameCanvas;
        return this;
    }
    

    function paint_1(graphics) {
        this.gameCanvas.nonBotPaint_1(graphics);
    }
}


