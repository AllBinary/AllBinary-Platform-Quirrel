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
// package org.allbinary.math

::NamedAngle <- class(::Angle) {
    static jclassname = "NamedAngle";
    static jpackage = "org.allbinary.math";
    static jinterfaces = " ";
    name = null;

    function initFields_NamedAngle() {
        ;
    }
    

    function jinit_NamedAngle_2(angle, name) {
        ::Angle.jinit_Angle_1.call(this, angle);
        this.initFields_NamedAngle();
        this.name = name;
        return this;
    }
}


