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
// package org.allbinary.input.motion

::AllMotionRecognizer <- class(::JObject) {
    static jclassname = "AllMotionRecognizer";
    static jpackage = "org.allbinary.input.motion";
    static jinterfaces = " ";
    id = 0;

    function initFields_AllMotionRecognizer() {
        ;
    }
    function staticGet_index() {
        if (!("AllMotionRecognizer.index" in ::jstatic)) {
            ::jstatic["AllMotionRecognizer.index"] <- 0;
            ::jstatic["AllMotionRecognizer.index"] <- 0;
        }
        return ::jstatic["AllMotionRecognizer.index"];
    }
    function staticSet_index(value) {
        ::jstatic["AllMotionRecognizer.index"] <- value;
        return value;
    };
    

    function jinit_AllMotionRecognizer_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AllMotionRecognizer();
        this.id = ::jint(::AllMotionRecognizer.staticSet_index(::jint(::AllMotionRecognizer.staticGet_index() + 1)) - 1);
        return this;
    }
    

    function processStartMotionEvent_4(x, y, deviceId, modifiers) {
    }
    

    function processEndMotionEvent_4(x, y, deviceId, modifiers) {
    }
    

    function processDraggedMotionEvent_4(x, y, deviceId, modifiers) {
    }
    

    function processMovedMotionEvent_4(x, y, deviceId, modifiers) {
    }
    

    function processScrolledMotionEvent_4(x, y, deviceId, modifiers) {
    }
    

    function getId_0() {
        return this.id;
    }
}


