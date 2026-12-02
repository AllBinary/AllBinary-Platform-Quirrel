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
// package org.allbinary.graphics

::Line <- class(::JObject) {
    static jclassname = "Line";
    static jpackage = "org.allbinary.graphics";
    static jinterfaces = " ";
    p1 = null;
    p2 = null;
    deltaX = 0.0;
    deltaY = 0.0;

    function initFields_Line() {
        ;
        ;
        this.deltaX = 0.0;
        this.deltaY = 0.0;
    }
    

    function jinit_Line_2(p1, p2) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Line();
        this.p1 = ::PointFactory.getInstance_0().ZERO_ZERO;
        this.p2 = this.p1;
        this.setP1_1(p1);
        this.setP2_1(p2);
        return this;
    }
    

    function getGradient_0() {
        return (this.getDeltaY_0() / this.getDeltaX_0());
    }
    

    function update_0() {
        this.deltaX = ((this.getP1_0().getX_0()).tofloat() - (this.getP2_0().getX_0()).tofloat());
        this.deltaY = ((this.getP1_0().getY_0()).tofloat() - (this.getP2_0().getY_0()).tofloat());
    }
    

    function getDeltaX_0() {
        return this.deltaX;
    }
    

    function getDeltaY_0() {
        return this.deltaY;
    }
    

    function getP1_0() {
        return this.p1;
    }
    

    function getP2_0() {
        return this.p2;
    }
    

    function setP1_1(p1) {
        this.p1 = p1;
        this.update_0();
    }
    

    function setP2_1(p2) {
        this.p2 = p2;
        this.update_0();
    }
}


