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
// package org.allbinary.game.paint

::ColorFillPaintable <- class(::ColorFillBasePaintable) {
    static jclassname = "ColorFillPaintable";
    static jpackage = "org.allbinary.game.paint";
    static jinterfaces = " ";
    displayInfoSingleton = null;

    function initFields_ColorFillPaintable() {
        this.displayInfoSingleton = ::DisplayInfoSingleton.getInstance_0();
    }
    

    function jinit_ColorFillPaintable_1(basicColor) {
        ::ColorFillBasePaintable.jinit_ColorFillBasePaintable_1.call(this, basicColor);
        this.initFields_ColorFillPaintable();
        return this;
    }
    

    function paint_1(graphics) {
        graphics.setColor_1(this.colorP);
        graphics.fillRect_4(0, 0, this.displayInfoSingleton.getLastWidth_0(), this.displayInfoSingleton.getLastHeight_0());
    }
}


