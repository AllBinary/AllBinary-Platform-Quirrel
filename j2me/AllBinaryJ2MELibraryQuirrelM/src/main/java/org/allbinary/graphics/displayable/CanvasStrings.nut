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
// package org.allbinary.graphics.displayable

::CanvasStrings <- class(::JObject) {
    static jclassname = "CanvasStrings";
    static jpackage = "org.allbinary.graphics.displayable";
    static jinterfaces = " ";
    static jclinitstate = [0, "CanvasStrings"];
    CONSTRUCTOR = null;
    PAUSE = null;
    UN_PAUSE = null;
    SET_FULL_SCREEN_MODE = null;
    SIZE_CHANGED = null;
    SCALED_IMAGES = null;
    PAINT = null;
    ON_DISPLAY_CHANGE_EVENT = null;
    UPDATE_MEASUREMENT = null;
    FD_WIDTH = null;
    FD_HEIGHT = null;
    EMPTY_CHILD_NAME_LIST = null;
    ABOUT = null;
    OPTIONS = null;
    FONT_ATLAS = null;
    OBJ_MODEL = null;
    MD2_MODEL = null;
    _PNG = null;

    function initFields_CanvasStrings() {
        this.CONSTRUCTOR = "MyCanvas::MyCanvas";
        this.PAUSE = "MyCanvas::pause";
        this.UN_PAUSE = "MyCanvas::unPause";
        this.SET_FULL_SCREEN_MODE = "setFullScreenMode";
        this.SIZE_CHANGED = "sizeChanged";
        this.SCALED_IMAGES = "scaledImages";
        this.PAINT = "paint";
        this.ON_DISPLAY_CHANGE_EVENT = "onDisplayChangeEvent";
        this.UPDATE_MEASUREMENT = "updateMeasurement";
        this.FD_WIDTH = " font/display width: ";
        this.FD_HEIGHT = " font/display height: ";
        this.EMPTY_CHILD_NAME_LIST = ::BasicArrayListUtil.getInstance_0().getImmutableInstance_0();
        this.ABOUT = "About";
        this.OPTIONS = "Options";
        this.FONT_ATLAS = "/font.png";
        this.OBJ_MODEL = "_obj";
        this.MD2_MODEL = "_md2";
        this._PNG = ".png";
    }

    function jinit_CanvasStrings_0() {
        if (::CanvasStrings.jclinitstate[0] != 3) ::jclinit(::CanvasStrings);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CanvasStrings();
        return this;
    }
    function staticGet_instance() {
        if (::CanvasStrings.jclinitstate[0] != 3) {
            ::jclinit(::CanvasStrings);
            if (!("CanvasStrings.instance" in ::jstatic)) {
                ::jstatic["CanvasStrings.instance"] <- null;
                ::jstatic["CanvasStrings.instance"] <- ::CanvasStrings().jinit_CanvasStrings_0();
            }
        }
        return ::jstatic["CanvasStrings.instance"];
    }
    function staticSet_instance(value) {
        if (::CanvasStrings.jclinitstate[0] != 3) ::jclinit(::CanvasStrings);
        ::jstatic["CanvasStrings.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::CanvasStrings, ["instance"]);
    }
    

    function getInstance_0() {
        return ::CanvasStrings.staticGet_instance();
    }
}


