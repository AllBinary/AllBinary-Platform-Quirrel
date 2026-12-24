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

::AllBinaryVibration <- class(::AllBinaryVibrationME) {
    static jclassname = "AllBinaryVibration";
    static jpackage = "org.allbinary.media";
    static jinterfaces = " ";
    static jclinitstate = [0, "AllBinaryVibration"];
    vibrator = null;

    function initFields_AllBinaryVibration() {
        this.vibrator = ::ResourceUtil.getInstance_0().getContext_0().getSystemService_1(::Context.staticGet_VIBRATOR_SERVICE());
    }
    function staticGet_VIBRATION() {
        if (::AllBinaryVibration.jclinitstate[0] != 3) {
            ::jclinit(::AllBinaryVibration);
            if (!("AllBinaryVibration.VIBRATION" in ::jstatic)) {
                ::jstatic["AllBinaryVibration.VIBRATION"] <- null;
                ::jstatic["AllBinaryVibration.VIBRATION"] <- ::AllBinaryNoVibration.staticGet_NO_VIBRATION();
            }
        }
        return ::jstatic["AllBinaryVibration.VIBRATION"];
    }
    function staticSet_VIBRATION(value) {
        if (::AllBinaryVibration.jclinitstate[0] != 3) ::jclinit(::AllBinaryVibration);
        ::jstatic["AllBinaryVibration.VIBRATION"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AllBinaryVibration, ["VIBRATION"]);
    }
    

    function jinit_AllBinaryVibration_0() {
        if (::AllBinaryVibration.jclinitstate[0] != 3) ::jclinit(::AllBinaryVibration);
        ::AllBinaryVibrationME.jinit_AllBinaryVibrationME_0.call(this);
        this.initFields_AllBinaryVibration();
        return this;
    }
    

    function getInstance_0() {
        return ::AllBinaryVibration.staticGet_VIBRATION();
    }
    

    function init_0() {
        if (::AllBinaryVibration.jclinitstate[0] != 3) ::jclinit(::AllBinaryVibration);
        if ((::jcall(::GameConfigurationCentral.getInstance_0().VIBRATION.getValue_0(), "intValue_0") == 0)) {
            ::AllBinaryVibration.staticSet_VIBRATION(::AllBinaryNoVibration.staticGet_NO_VIBRATION());
        } else {
            ::AllBinaryVibration.staticSet_VIBRATION(::AllBinaryVibration().jinit_AllBinaryVibration_0());
        }
    }
    

    function vibrate_3(duration, type_, volume) {
        this.vibrator.vibrate_1(duration);
    }
}


