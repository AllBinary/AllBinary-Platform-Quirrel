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

::ColorFillBasePaintable <- class(::Paintable) {
    static jclassname = "ColorFillBasePaintable";
    static jpackage = "org.allbinary.game.paint";
    static jinterfaces = " ColorCompositeInterface ";
    basicColor = null;
    colorP = 0;

    function initFields_ColorFillBasePaintable() {
        this.basicColor = ::BasicColorFactory.getInstance_0().WHITE;
        this.colorP = 0;
    }
    

    function jinit_ColorFillBasePaintable_1(basicColor) {
        ::Paintable.jinit_Paintable_0.call(this);
        this.initFields_ColorFillBasePaintable();
        this.setBasicColorP_1(basicColor);
        return this;
    }
    

    function setBasicColorP_1(basicColor) {
        this.basicColor = basicColor;
        this.setColor_1(::jcall(this.getBasicColorP_0(), "intValue_0"));
    }
    

    function getBasicColorP_0() {
        return this.basicColor;
    }
    

    function getColor_0() {
        return this.colorP;
    }
    

    function setColor_1(color) {
        this.colorP = color;
    }
    

    function paint_1(graphics) {
    }
}


