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
    static jclinitstate = [0, "ScaleFactorFactory"];
    DEFAULT_SCALE_FACTOR = 0;
    DEFAULT_SCALE_VALUE = 0;

    function initFields_ScaleFactorFactory() {
        this.DEFAULT_SCALE_FACTOR = 10;
        this.DEFAULT_SCALE_VALUE = 1024;
    }

    function jinit_ScaleFactorFactory_0() {
        if (::ScaleFactorFactory.jclinitstate[0] != 3) ::jclinit(::ScaleFactorFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ScaleFactorFactory();
        return this;
    }
    function staticGet_instance() {
        if (::ScaleFactorFactory.jclinitstate[0] != 3) {
            ::jclinit(::ScaleFactorFactory);
            if (!("ScaleFactorFactory.instance" in ::jstatic)) {
                ::jstatic["ScaleFactorFactory.instance"] <- null;
                ::jstatic["ScaleFactorFactory.instance"] <- ::ScaleFactorFactory().jinit_ScaleFactorFactory_0();
            }
        }
        return ::jstatic["ScaleFactorFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::ScaleFactorFactory.jclinitstate[0] != 3) ::jclinit(::ScaleFactorFactory);
        ::jstatic["ScaleFactorFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ScaleFactorFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ScaleFactorFactory.staticGet_instance();
    }
}


