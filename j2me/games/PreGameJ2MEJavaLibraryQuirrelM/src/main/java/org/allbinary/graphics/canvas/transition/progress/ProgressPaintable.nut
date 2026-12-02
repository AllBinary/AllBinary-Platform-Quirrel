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
// package org.allbinary.graphics.canvas.transition.progress

::ProgressPaintable <- class(::Paintable) {
    static jclassname = "ProgressPaintable";
    static jpackage = "org.allbinary.graphics.canvas.transition.progress";
    static jinterfaces = " ";
    progressCanvas = null;

    function initFields_ProgressPaintable() {
        ;
    }
    

    function jinit_ProgressPaintable_1(progressCanvas) {
        ::Paintable.jinit_Paintable_0.call(this);
        this.initFields_ProgressPaintable();
        this.progressCanvas = progressCanvas;
        return this;
    }
    

    function paint_1(graphics) {
        this.progressCanvas.paint2_1(graphics);
    }
}


