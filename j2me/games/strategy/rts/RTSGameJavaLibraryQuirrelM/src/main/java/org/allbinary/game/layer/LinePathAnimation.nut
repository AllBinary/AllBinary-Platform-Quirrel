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

::LinePathAnimation <- class(::JObject) {
    static jclassname = "LinePathAnimation";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";

    function initFields_LinePathAnimation() {
    }

    function jinit_LinePathAnimation_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LinePathAnimation();
        return this;
    }
    function staticGet_instance() {
        if (!("LinePathAnimation.instance" in ::jstatic)) {
            ::jstatic["LinePathAnimation.instance"] <- null;
            ::jstatic["LinePathAnimation.instance"] <- ::LinePathAnimation().jinit_LinePathAnimation_0();
        }
        return ::jstatic["LinePathAnimation.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["LinePathAnimation.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::LinePathAnimation.staticGet_instance();
    }
    

    function paint_4(graphics, point, nextPoint, tiledLayer) {
        graphics.drawLine_4(nextPoint.getX_0(), nextPoint.getY_0(), point.getX_0(), point.getY_0());
    }
}


