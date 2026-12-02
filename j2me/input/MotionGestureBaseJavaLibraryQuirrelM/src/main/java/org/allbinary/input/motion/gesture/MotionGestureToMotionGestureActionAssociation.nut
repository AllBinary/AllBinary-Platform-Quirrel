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
// package org.allbinary.input.motion.gesture

::MotionGestureToMotionGestureActionAssociation <- class(::JObject) {
    static jclassname = "MotionGestureToMotionGestureActionAssociation";
    static jpackage = "org.allbinary.input.motion.gesture";
    static jinterfaces = " ";
    list = null;
    motionGestureAction = null;

    function initFields_MotionGestureToMotionGestureActionAssociation() {
        ;
        ;
    }
    

    function jinit_MotionGestureToMotionGestureActionAssociation_2(list, commandAction) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MotionGestureToMotionGestureActionAssociation();
        this.list = list;
        this.motionGestureAction = commandAction;
        return this;
    }
    

    function getMotionGesture_0() {
        return this.list;
    }
    

    function setMotionGestures_1(list) {
        this.list = list;
    }
    

    function getCommandAction_0() {
        return this.motionGestureAction;
    }
    

    function setMotionGestureAction_1(commandAction) {
        this.motionGestureAction = commandAction;
    }
    

    function isMotionGestureArrayEquals_1(aList) {
        local size = aList.size_0();
        if ((this.list.size_0() != size)) {
            return false;
        }
        for (local i = ::jint(size - 1); (i >= 0); i--) {
            if ((aList.objectArray[i] != this.list.objectArray[i])) {
                return false;
            }
        }
        return true;
    }
}


