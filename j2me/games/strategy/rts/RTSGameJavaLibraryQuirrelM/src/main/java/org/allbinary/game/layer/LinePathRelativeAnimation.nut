/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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

::LinePathRelativeAnimation <- class(::LinePathAnimation) {
    static jclassname = "LinePathRelativeAnimation";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    static jclinitstate = [0, "LinePathRelativeAnimation"];

    function initFields_LinePathRelativeAnimation() {
    }

    function jinit_LinePathRelativeAnimation_0() {
        if (::LinePathRelativeAnimation.jclinitstate[0] != 3) ::jclinit(::LinePathRelativeAnimation);
        ::LinePathAnimation.jinit_LinePathAnimation_0.call(this);
        this.initFields_LinePathRelativeAnimation();
        return this;
    }
    function staticGet_instanceC() {
        if (::LinePathRelativeAnimation.jclinitstate[0] != 3) {
            ::jclinit(::LinePathRelativeAnimation);
            if (!("LinePathRelativeAnimation.instanceC" in ::jstatic)) {
                ::jstatic["LinePathRelativeAnimation.instanceC"] <- null;
                ::jstatic["LinePathRelativeAnimation.instanceC"] <- ::LinePathRelativeAnimation().jinit_LinePathRelativeAnimation_0();
            }
        }
        return ::jstatic["LinePathRelativeAnimation.instanceC"];
    }
    function staticSet_instanceC(value) {
        if (::LinePathRelativeAnimation.jclinitstate[0] != 3) ::jclinit(::LinePathRelativeAnimation);
        ::jstatic["LinePathRelativeAnimation.instanceC"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::LinePathRelativeAnimation, ["instanceC"]);
    }
    

    function getInstance_0() {
        return ::LinePathRelativeAnimation.staticGet_instanceC();
    }
    

    function paint_4(graphics, point, nextPoint, tiledLayer) {
        graphics.drawLine_4(::jint(nextPoint.getX_0() - tiledLayer.getXP_0()), ::jint(nextPoint.getY_0() - tiledLayer.getYP_0()), ::jint(point.getX_0() - tiledLayer.getXP_0()), ::jint(point.getY_0() - tiledLayer.getYP_0()));
    }
}


