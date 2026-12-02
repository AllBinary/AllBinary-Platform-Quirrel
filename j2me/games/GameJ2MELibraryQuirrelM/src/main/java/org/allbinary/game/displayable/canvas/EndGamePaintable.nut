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

::EndGamePaintable <- class(::Paintable) {
    static jclassname = "EndGamePaintable";
    static jpackage = "org.allbinary.game.displayable.canvas";
    static jinterfaces = " ";
    gameCanvas = null;

    function initFields_EndGamePaintable() {
        ;
    }
    

    function jinit_EndGamePaintable_1(gameCanvas) {
        ::Paintable.jinit_Paintable_0.call(this);
        this.initFields_EndGamePaintable();
        this.gameCanvas = gameCanvas;
        return this;
    }
    

    function paint_1(graphics) {
        this.gameCanvas.paintGameOver_1(graphics);
    }
}


