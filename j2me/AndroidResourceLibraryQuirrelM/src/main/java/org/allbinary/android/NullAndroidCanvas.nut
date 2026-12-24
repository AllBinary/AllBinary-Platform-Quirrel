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
// package org.allbinary.android

::NullAndroidCanvas <- class(::JObject) {
    static jclassname = "NullAndroidCanvas";
    static jpackage = "org.allbinary.android";
    static jinterfaces = " ";
    static jclinitstate = [0, "NullAndroidCanvas"];

    function initFields_NullAndroidCanvas() {
    }

    function jinit_NullAndroidCanvas_0() {
        if (::NullAndroidCanvas.jclinitstate[0] != 3) ::jclinit(::NullAndroidCanvas);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NullAndroidCanvas();
        return this;
    }
    function staticGet_NULL_CANVAS() {
        if (::NullAndroidCanvas.jclinitstate[0] != 3) {
            ::jclinit(::NullAndroidCanvas);
            if (!("NullAndroidCanvas.NULL_CANVAS" in ::jstatic)) {
                ::jstatic["NullAndroidCanvas.NULL_CANVAS"] <- null;
                ::jstatic["NullAndroidCanvas.NULL_CANVAS"] <- ::Canvas().jinit_Canvas_0();
            }
        }
        return ::jstatic["NullAndroidCanvas.NULL_CANVAS"];
    }
    function staticSet_NULL_CANVAS(value) {
        if (::NullAndroidCanvas.jclinitstate[0] != 3) ::jclinit(::NullAndroidCanvas);
        ::jstatic["NullAndroidCanvas.NULL_CANVAS"] <- value;
        return value;
    };
    function staticGet_NULL_MEDIA_PLAYER() {
        if (::NullAndroidCanvas.jclinitstate[0] != 3) {
            ::jclinit(::NullAndroidCanvas);
            if (!("NullAndroidCanvas.NULL_MEDIA_PLAYER" in ::jstatic)) {
                ::jstatic["NullAndroidCanvas.NULL_MEDIA_PLAYER"] <- null;
                ::jstatic["NullAndroidCanvas.NULL_MEDIA_PLAYER"] <- ::MediaPlayer().jinit_MediaPlayer_0();
            }
        }
        return ::jstatic["NullAndroidCanvas.NULL_MEDIA_PLAYER"];
    }
    function staticSet_NULL_MEDIA_PLAYER(value) {
        if (::NullAndroidCanvas.jclinitstate[0] != 3) ::jclinit(::NullAndroidCanvas);
        ::jstatic["NullAndroidCanvas.NULL_MEDIA_PLAYER"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NullAndroidCanvas, ["NULL_CANVAS", "NULL_MEDIA_PLAYER"]);
    }
}


