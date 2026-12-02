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
// package org.allbinary.animation.vector

::LineAnimation <- class(::Animation) {
    static jclassname = "LineAnimation";
    static jpackage = "org.allbinary.animation.vector";
    static jinterfaces = " ColorCompositeInterface PositionInterface ";
    newLine = null;
    tempLine = null;
    line = null;

    function initFields_LineAnimation() {
        this.newLine = ::jnewarray2(2, 2, 0);
        this.tempLine = ::NullUtil.getInstance_0().NULL_INT_ARRAY_ARRAY;
        this.line = ::jnewarray2(2, 2, 0);
    }
    

    function jinit_LineAnimation_1(basicColor) {
        ::Animation.jinit_Animation_0.call(this);
        this.initFields_LineAnimation();
        this.setBasicColorP_1(basicColor);
        return this;
    }
    

    function init_2(x, y) {
        this.newLine[0][0] = x;
        this.newLine[0][1] = y;
        this.newLine[1][0] = x;
        this.newLine[1][1] = y;
        this.tempLine = this.line;
        this.line = this.newLine;
        this.newLine = this.tempLine;
    }
    

    function setPosition_3(x, y, z) {
        this.newLine[0][0] = this.line[1][0];
        this.newLine[0][1] = this.line[1][1];
        this.newLine[1][0] = x;
        this.newLine[1][1] = y;
        this.tempLine = this.line;
        this.line = this.newLine;
        this.newLine = this.tempLine;
    }
    

    function paintXY_3(graphics, x, y) {
        local currentLine = this.line;
        this.basicSetColorUtil.setBasicColorP3_3(graphics, this.getBasicColorP_0(), this.getColor_0());
        graphics.drawLine_4(currentLine[0][0], currentLine[0][1], currentLine[1][0], currentLine[1][1]);
    }
    

    function nextFrame_0() {
    }
    

    function getBasicColorP_0() {
        return ::Animation.getBasicColorP_0.call(this);
    }
    

    function setBasicColorP_1(basicColor) {
        ::Animation.setBasicColorP_1.call(this, basicColor);
    }
}


