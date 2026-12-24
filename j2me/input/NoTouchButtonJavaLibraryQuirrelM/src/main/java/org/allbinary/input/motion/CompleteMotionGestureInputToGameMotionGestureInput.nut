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

::CompleteMotionGestureInputToGameMotionGestureInput <- class(::JObject) {
    static jclassname = "CompleteMotionGestureInputToGameMotionGestureInput";
    static jpackage = "org.allbinary.input.motion";
    static jinterfaces = " ";
    static jclinitstate = [0, "CompleteMotionGestureInputToGameMotionGestureInput"];
    commonStrings = null;

    function initFields_CompleteMotionGestureInputToGameMotionGestureInput() {
        this.commonStrings = ::CommonStrings.getInstance_0();
    }

    function jinit_CompleteMotionGestureInputToGameMotionGestureInput_0() {
        if (::CompleteMotionGestureInputToGameMotionGestureInput.jclinitstate[0] != 3) ::jclinit(::CompleteMotionGestureInputToGameMotionGestureInput);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CompleteMotionGestureInputToGameMotionGestureInput();
        return this;
    }
    function staticGet_instance() {
        if (::CompleteMotionGestureInputToGameMotionGestureInput.jclinitstate[0] != 3) {
            ::jclinit(::CompleteMotionGestureInputToGameMotionGestureInput);
            if (!("CompleteMotionGestureInputToGameMotionGestureInput.instance" in ::jstatic)) {
                ::jstatic["CompleteMotionGestureInputToGameMotionGestureInput.instance"] <- null;
                ::jstatic["CompleteMotionGestureInputToGameMotionGestureInput.instance"] <- ::CompleteMotionGestureInputToGameMotionGestureInput().jinit_CompleteMotionGestureInputToGameMotionGestureInput_0();
            }
        }
        return ::jstatic["CompleteMotionGestureInputToGameMotionGestureInput.instance"];
    }
    function staticSet_instance(value) {
        if (::CompleteMotionGestureInputToGameMotionGestureInput.jclinitstate[0] != 3) ::jclinit(::CompleteMotionGestureInputToGameMotionGestureInput);
        ::jstatic["CompleteMotionGestureInputToGameMotionGestureInput.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::CompleteMotionGestureInputToGameMotionGestureInput, ["instance"]);
    }
    

    function getInstance_0() {
        return ::CompleteMotionGestureInputToGameMotionGestureInput.staticGet_instance();
    }
    

    function init_0() {
        ::PreLogUtil.put_3("No Touch Button = No Compound Motion Gestures", this, this.commonStrings.INIT);
    }
}


