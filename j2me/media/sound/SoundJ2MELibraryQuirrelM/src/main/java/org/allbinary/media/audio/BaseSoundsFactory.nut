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

::BaseSoundsFactory <- class(::JObject) {
    static jclassname = "BaseSoundsFactory";
    static jpackage = "org.allbinary.media.audio";
    static jinterfaces = " SoundsFactoryInterface ";
    initialized = false;

    function initFields_BaseSoundsFactory() {
        this.initialized = false;
    }

    function jinit_BaseSoundsFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BaseSoundsFactory();
        return this;
    }
    

    function init_0() {
    }
    

    function getSoundInterfaceArray_0() {
        return ::jnewarray(0, null);
    }
    

    function setInitialized_1(initialized) {
        this.initialized = initialized;
    }
    

    function isInitialized_0() {
        return this.initialized;
    }
}


