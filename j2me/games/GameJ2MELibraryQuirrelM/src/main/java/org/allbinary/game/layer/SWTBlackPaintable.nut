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

::SWTBlackPaintable <- class(::Paintable) {
    static jclassname = "SWTBlackPaintable";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    basicSetColorUtil = null;
    BLACK = null;

    function initFields_SWTBlackPaintable() {
        this.basicSetColorUtil = ::BasicColorSetUtil.getInstance_0();
        this.BLACK = ::BasicColorFactory.getInstance_0().BLACK;
    }

    function jinit_SWTBlackPaintable_0() {
        ::Paintable.jinit_Paintable_0.call(this);
        this.initFields_SWTBlackPaintable();
        return this;
    }
    

    function paint_1(graphics) {
        this.basicSetColorUtil.setBasicColorP_2(graphics, this.BLACK);
    }
}


