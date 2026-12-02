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
// package org.allbinary.animation

::Animation <- class(::JObject) {
    static jclassname = "Animation";
    static jpackage = "org.allbinary.animation";
    static jinterfaces = " AnimationInterface OpenGLSurfaceChangedInterface ";
    basicSetColorUtil = null;
    basicColor = null;
    colorP = 0;
    changeBasicColorP = null;
    changeColorP = 0;
    alphaP = 0;

    function initFields_Animation() {
        this.basicSetColorUtil = ::BasicColorSetUtil.getInstance_0();
        this.basicColor = ::BasicColorFactory.getInstance_0().WHITE;
        this.colorP = 0;
        this.changeBasicColorP = ::BasicColorFactory.getInstance_0().NULL_COLOR;
        this.changeColorP = 0;
        this.alphaP = 0;
    }
    

    function jinit_Animation_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Animation();
        return this;
    }
    

    function setAlpha_1(alpha) {
        this.alphaP = alpha;
    }
    

    function nextFrame_0() {
    }
    

    function paintXY_3(graphics, x, y) {
        this.basicSetColorUtil.setBasicColorP3_3(graphics, this.getBasicColorP_0(), this.getColor_0());
    }
    

    function paintThreedXYZ_4(graphics, x, y, z) {
    }
    

    function isThreed_0() {
        return false;
    }
    

    function getBasicColorP_0() {
        return this.basicColor;
    }
    

    function setBasicColorP_1(basicColor) {
        this.basicColor = basicColor;
        this.colorP = ::jcall(this.basicColor, "intValue_0");
    }
    

    function setBackgroundBasicColorP_1(basicColor) {
    }
    

    function getChangeBasicColor_0() {
        return this.changeBasicColorP;
    }
    

    function changeBasicColor_1(basicColor) {
        this.changeBasicColorP = basicColor;
        this.changeColorP = ::jcall(this.changeBasicColorP, "intValue_0");
    }
    

    function getChangeColor_0() {
        return this.changeColorP;
    }
    

    function getColor_0() {
        return this.colorP;
    }
    

    function setScale_2(scaleX, scaleY) {
    }
    

    function setMaxScale_2(maxScaleX, maxScaleY) {
    }
    

    function set_1(gl) {
    }
    

    function setDx_1(dx) {
    }
    

    function getDx_0() {
        return 0;
    }
    

    function setDy_1(dy) {
    }
    

    function getDy_0() {
        return 0;
    }
}


