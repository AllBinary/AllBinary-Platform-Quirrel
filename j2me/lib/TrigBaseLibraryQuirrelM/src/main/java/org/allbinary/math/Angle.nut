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
// package org.allbinary.math

::Angle <- class(::JObject) {
    static jclassname = "Angle";
    static jpackage = "org.allbinary.math";
    static jinterfaces = " ";
    value = 0;

    function initFields_Angle() {
        ;
    }
    

    function jinit_Angle_1(angle) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Angle();
        this.value = angle;
        return this;
    }
    

    function getValue_0() {
        return this.value;
    }
}


