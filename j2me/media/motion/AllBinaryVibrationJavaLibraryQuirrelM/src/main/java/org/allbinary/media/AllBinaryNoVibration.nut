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
// package org.allbinary.media

::AllBinaryNoVibration <- class(::AllBinaryVibrationME) {
    static jclassname = "AllBinaryNoVibration";
    static jpackage = "org.allbinary.media";
    static jinterfaces = " ";

    function initFields_AllBinaryNoVibration() {
    }

    function jinit_AllBinaryNoVibration_0() {
        ::AllBinaryVibrationME.jinit_AllBinaryVibrationME_0.call(this);
        this.initFields_AllBinaryNoVibration();
        return this;
    }
    function staticGet_NO_VIBRATION() {
        if (!("AllBinaryNoVibration.NO_VIBRATION" in ::jstatic)) {
            ::jstatic["AllBinaryNoVibration.NO_VIBRATION"] <- null;
            ::jstatic["AllBinaryNoVibration.NO_VIBRATION"] <- ::AllBinaryNoVibration().jinit_AllBinaryNoVibration_0();
        }
        return ::jstatic["AllBinaryNoVibration.NO_VIBRATION"];
    }
    function staticSet_NO_VIBRATION(value) {
        ::jstatic["AllBinaryNoVibration.NO_VIBRATION"] <- value;
        return value;
    };
    

    function vibrate_3(duration, type_, volume) {
    }
}


