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
// package org.allbinary.media.audio

::EarlySoundsFactory <- class(::BaseSoundsFactory) {
    static jclassname = "EarlySoundsFactory";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " ";
    static jclinitstate = [0, "EarlySoundsFactory"];

    function initFields_EarlySoundsFactory() {
    }

    function jinit_EarlySoundsFactory_0() {
        if (::EarlySoundsFactory.jclinitstate[0] != 3) ::jclinit(::EarlySoundsFactory);
        ::BaseSoundsFactory.jinit_BaseSoundsFactory_0.call(this);
        this.initFields_EarlySoundsFactory();
        return this;
    }
    function staticGet_instance() {
        if (::EarlySoundsFactory.jclinitstate[0] != 3) {
            ::jclinit(::EarlySoundsFactory);
            if (!("EarlySoundsFactory.instance" in ::jstatic)) {
                ::jstatic["EarlySoundsFactory.instance"] <- null;
                ::jstatic["EarlySoundsFactory.instance"] <- ::EarlySoundsFactory().jinit_EarlySoundsFactory_0();
            }
        }
        return ::jstatic["EarlySoundsFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::EarlySoundsFactory.jclinitstate[0] != 3) ::jclinit(::EarlySoundsFactory);
        ::jstatic["EarlySoundsFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::EarlySoundsFactory, ["instance"]);
    }
    

    function getSoundInterfaceArray_0() {
        local soundInterfaceArray = ::jnewarray(2, null);
        local index = 0;
        { let jix1 = index++; soundInterfaceArray[jix1] = ::SelectSound.getInstance_0() };
        { let jix1 = index++; soundInterfaceArray[jix1] = ::ErrorSound.getInstance_0() };
        return soundInterfaceArray;
    }
    

    function getInstance_0() {
        return ::EarlySoundsFactory.staticGet_instance();
    }
}


