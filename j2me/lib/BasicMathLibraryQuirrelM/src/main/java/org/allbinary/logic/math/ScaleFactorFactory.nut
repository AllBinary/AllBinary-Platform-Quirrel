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
// package org.allbinary.logic.math

::ScaleFactorFactory <- class(::JObject) {
    static jclassname = "ScaleFactorFactory";
    static jpackage = "org.allbinary.logic.math";
    static jinterfaces = " ";
    DEFAULT_SCALE_FACTOR = 0;
    DEFAULT_SCALE_VALUE = 0;

    function initFields_ScaleFactorFactory() {
        this.DEFAULT_SCALE_FACTOR = 10;
        this.DEFAULT_SCALE_VALUE = 1024;
    }

    function jinit_ScaleFactorFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ScaleFactorFactory();
        return this;
    }
    function staticGet_instance() {
        if (!("ScaleFactorFactory.instance" in ::jstatic)) {
            ::jstatic["ScaleFactorFactory.instance"] <- null;
            ::jstatic["ScaleFactorFactory.instance"] <- ::ScaleFactorFactory().jinit_ScaleFactorFactory_0();
        }
        return ::jstatic["ScaleFactorFactory.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["ScaleFactorFactory.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::ScaleFactorFactory.staticGet_instance();
    }
}


