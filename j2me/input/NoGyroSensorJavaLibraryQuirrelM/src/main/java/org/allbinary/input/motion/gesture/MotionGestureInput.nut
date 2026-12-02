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

::MotionGestureInput <- class(::Input) {
    static jclassname = "MotionGestureInput";
    static jpackage = "org.allbinary.input.motion.gesture";
    static jinterfaces = " ";

    function initFields_MotionGestureInput() {
    }
    

    function jinit_MotionGestureInput_2(id, name) {
        ::Input.jinit_Input_2.call(this, id, name);
        this.initFields_MotionGestureInput();
        local inputFactory = ::InputFactory.getInstance_0();
        inputFactory.add_2(this.getId_0(), this);
        return this;
    }
}


