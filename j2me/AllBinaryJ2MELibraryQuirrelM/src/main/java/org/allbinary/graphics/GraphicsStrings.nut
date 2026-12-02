/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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

::GraphicsStrings <- class(::JObject) {
    static jclassname = "GraphicsStrings";
    static jpackage = "org.allbinary.graphics";
    static jinterfaces = " ";
    ANIMATION = null;
    ANGLE = null;
    MOVEMENT_ANGLE = null;
    ROTATION = null;
    OPACITY = null;
    HTML = null;
    WIDTH = null;
    HEIGHT = null;

    function initFields_GraphicsStrings() {
        this.ANIMATION = "animation";
        this.ANGLE = "angle";
        this.MOVEMENT_ANGLE = "movement_angle";
        this.ROTATION = "rotation";
        this.OPACITY = "opacity";
        this.HTML = "HTML";
        this.WIDTH = "width";
        this.HEIGHT = "height";
    }

    function jinit_GraphicsStrings_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GraphicsStrings();
        return this;
    }
    function staticGet_instance() {
        if (!("GraphicsStrings.instance" in ::jstatic)) {
            ::jstatic["GraphicsStrings.instance"] <- null;
            ::jstatic["GraphicsStrings.instance"] <- ::GraphicsStrings().jinit_GraphicsStrings_0();
        }
        return ::jstatic["GraphicsStrings.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["GraphicsStrings.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::GraphicsStrings.staticGet_instance();
    }
}


