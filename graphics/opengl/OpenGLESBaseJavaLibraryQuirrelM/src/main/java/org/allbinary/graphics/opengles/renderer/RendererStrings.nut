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
// package org.allbinary.graphics.opengles.renderer

::RendererStrings <- class(::JObject) {
    static jclassname = "RendererStrings";
    static jpackage = "org.allbinary.graphics.opengles.renderer";
    static jinterfaces = " ";
    ON_SURFACE_CREATED = null;
    ON_SURFACE_CHANGED = null;
    ON_DRAW_FRAME = null;
    ON_DRAW_FRAME_THREED = null;
    ON_DRAW_FRAME_2D = null;

    function initFields_RendererStrings() {
        this.ON_SURFACE_CREATED = "onSurfaceCreated";
        this.ON_SURFACE_CHANGED = "onSurfaceChanged";
        this.ON_DRAW_FRAME = "onDrawFrame";
        this.ON_DRAW_FRAME_THREED = "onDrawFrameThreed";
        this.ON_DRAW_FRAME_2D = "onDrawFrame2d";
    }

    function jinit_RendererStrings_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_RendererStrings();
        return this;
    }
    function staticGet_instance() {
        if (!("RendererStrings.instance" in ::jstatic)) {
            ::jstatic["RendererStrings.instance"] <- null;
            ::jstatic["RendererStrings.instance"] <- ::RendererStrings().jinit_RendererStrings_0();
        }
        return ::jstatic["RendererStrings.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["RendererStrings.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::RendererStrings.staticGet_instance();
    }
}


