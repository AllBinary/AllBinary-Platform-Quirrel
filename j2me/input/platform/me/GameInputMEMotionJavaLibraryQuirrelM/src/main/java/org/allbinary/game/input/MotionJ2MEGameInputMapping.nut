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
// package org.allbinary.game.input

::MotionJ2MEGameInputMapping <- class(::J2MEGameInputMapping) {
    static jclassname = "MotionJ2MEGameInputMapping";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " ";

    function initFields_MotionJ2MEGameInputMapping() {
    }

    function jinit_MotionJ2MEGameInputMapping_0() {
        ::J2MEGameInputMapping.jinit_J2MEGameInputMapping_0.call(this);
        this.initFields_MotionJ2MEGameInputMapping();
        return this;
    }
    

    function getDefault_0() {
        return ::MotionJ2MEDefaultGameInputMapping().jinit_MotionJ2MEDefaultGameInputMapping_0().getInputMapping_0();
    }
}


