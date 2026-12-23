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

::OverScanColorFillPaintable <- class(::ColorFillPaintable) {
    static jclassname = "OverScanColorFillPaintable";
    static jpackage = "org.allbinary.game.paint";
    static jinterfaces = " ";

    function initFields_OverScanColorFillPaintable() {
    }
    

    function jinit_OverScanColorFillPaintable_1(basicColor) {
        ::ColorFillPaintable.jinit_ColorFillPaintable_1.call(this, basicColor);
        this.initFields_OverScanColorFillPaintable();
        return this;
    }
    

    function paint_1(graphics) {
        graphics.setColor_1(this.colorP);
        graphics.fillRect_4(::jint(-graphics.getClipX_0()), ::jint(-graphics.getClipY_0()), ::jint(this.displayInfoSingleton.getLastWidth_0() + (::jint(graphics.getClipX_0() * 2))), ::jint(this.displayInfoSingleton.getLastHeight_0() + (::jint(graphics.getClipY_0() * 2))));
    }
}


