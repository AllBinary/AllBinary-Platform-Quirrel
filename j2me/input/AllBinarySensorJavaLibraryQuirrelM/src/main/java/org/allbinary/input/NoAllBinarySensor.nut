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
// package org.allbinary.input

::NoAllBinarySensor <- class(::AllBinarySensor) {
    static jclassname = "NoAllBinarySensor";
    static jpackage = "org.allbinary.input";
    static jinterfaces = " ";
    static jclinitstate = [0, "NoAllBinarySensor"];

    function initFields_NoAllBinarySensor() {
    }
    function staticGet_instance() {
        if (::NoAllBinarySensor.jclinitstate[0] != 3) {
            ::jclinit(::NoAllBinarySensor);
            if (!("NoAllBinarySensor.instance" in ::jstatic)) {
                ::jstatic["NoAllBinarySensor.instance"] <- null;
                ::jstatic["NoAllBinarySensor.instance"] <- ::NoAllBinarySensor().jinit_NoAllBinarySensor_0();
            }
        }
        return ::jstatic["NoAllBinarySensor.instance"];
    }
    function staticSet_instance(value) {
        if (::NoAllBinarySensor.jclinitstate[0] != 3) ::jclinit(::NoAllBinarySensor);
        ::jstatic["NoAllBinarySensor.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NoAllBinarySensor, ["instance"]);
    }
    

    function getInstance_0() {
        return ::NoAllBinarySensor.staticGet_instance();
    }
    

    function jinit_NoAllBinarySensor_0() {
        if (::NoAllBinarySensor.jclinitstate[0] != 3) ::jclinit(::NoAllBinarySensor);
        ::AllBinarySensor.jinit_AllBinarySensor_0.call(this);
        this.initFields_NoAllBinarySensor();
        return this;
    }
}


