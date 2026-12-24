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
// package org.allbinary.layer

::LayerManagerNoDebug <- class(::LayerManagerLoggingBase) {
    static jclassname = "LayerManagerNoDebug";
    static jpackage = "org.allbinary.layer";
    static jinterfaces = " ";
    static jclinitstate = [0, "LayerManagerNoDebug"];

    function initFields_LayerManagerNoDebug() {
    }

    function jinit_LayerManagerNoDebug_0() {
        if (::LayerManagerNoDebug.jclinitstate[0] != 3) ::jclinit(::LayerManagerNoDebug);
        ::LayerManagerLoggingBase.jinit_LayerManagerLoggingBase_0.call(this);
        this.initFields_LayerManagerNoDebug();
        return this;
    }
    function staticGet_instance() {
        if (::LayerManagerNoDebug.jclinitstate[0] != 3) {
            ::jclinit(::LayerManagerNoDebug);
            if (!("LayerManagerNoDebug.instance" in ::jstatic)) {
                ::jstatic["LayerManagerNoDebug.instance"] <- null;
                ::jstatic["LayerManagerNoDebug.instance"] <- ::LayerManagerNoDebug().jinit_LayerManagerNoDebug_0();
            }
        }
        return ::jstatic["LayerManagerNoDebug.instance"];
    }
    function staticSet_instance(value) {
        if (::LayerManagerNoDebug.jclinitstate[0] != 3) ::jclinit(::LayerManagerNoDebug);
        ::jstatic["LayerManagerNoDebug.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::LayerManagerNoDebug, ["instance"]);
    }
    

    function getInstance_0() {
        return ::LayerManagerNoDebug.staticGet_instance();
    }
}


