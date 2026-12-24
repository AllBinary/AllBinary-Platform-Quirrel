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
// package org.allbinary.game.displayable.canvas

::NullAllBinaryGameCanvas <- class(::JObject) {
    static jclassname = "NullAllBinaryGameCanvas";
    static jpackage = "org.allbinary.game.displayable.canvas";
    static jinterfaces = " AllBinaryGameCanvasInterface ";
    static jclinitstate = [0, "NullAllBinaryGameCanvas"];

    function initFields_NullAllBinaryGameCanvas() {
    }

    function jinit_NullAllBinaryGameCanvas_0() {
        if (::NullAllBinaryGameCanvas.jclinitstate[0] != 3) ::jclinit(::NullAllBinaryGameCanvas);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NullAllBinaryGameCanvas();
        return this;
    }
    function staticGet_NULL_ALLBINARY_GAME_CANVAS() {
        if (::NullAllBinaryGameCanvas.jclinitstate[0] != 3) {
            ::jclinit(::NullAllBinaryGameCanvas);
            if (!("NullAllBinaryGameCanvas.NULL_ALLBINARY_GAME_CANVAS" in ::jstatic)) {
                ::jstatic["NullAllBinaryGameCanvas.NULL_ALLBINARY_GAME_CANVAS"] <- null;
                ::jstatic["NullAllBinaryGameCanvas.NULL_ALLBINARY_GAME_CANVAS"] <- ::NullAllBinaryGameCanvas().jinit_NullAllBinaryGameCanvas_0();
            }
        }
        return ::jstatic["NullAllBinaryGameCanvas.NULL_ALLBINARY_GAME_CANVAS"];
    }
    function staticSet_NULL_ALLBINARY_GAME_CANVAS(value) {
        if (::NullAllBinaryGameCanvas.jclinitstate[0] != 3) ::jclinit(::NullAllBinaryGameCanvas);
        ::jstatic["NullAllBinaryGameCanvas.NULL_ALLBINARY_GAME_CANVAS"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NullAllBinaryGameCanvas, ["NULL_ALLBINARY_GAME_CANVAS"]);
    }
    

    function getLayerManager_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function addCommand_1(cmd) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getHeight_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getWidth_0() {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function removeCommand_1(cmd) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function setCommandListener_1(l) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
}


