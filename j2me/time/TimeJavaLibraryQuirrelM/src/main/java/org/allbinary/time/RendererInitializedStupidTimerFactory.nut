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
// package org.allbinary.time

::RendererInitializedStupidTimerFactory <- class(::JObject) {
    static jclassname = "RendererInitializedStupidTimerFactory";
    static jpackage = "org.allbinary.time";
    static jinterfaces = " ";
    static jclinitstate = [0, "RendererInitializedStupidTimerFactory"];

    function initFields_RendererInitializedStupidTimerFactory() {
    }

    function jinit_RendererInitializedStupidTimerFactory_0() {
        if (::RendererInitializedStupidTimerFactory.jclinitstate[0] != 3) ::jclinit(::RendererInitializedStupidTimerFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_RendererInitializedStupidTimerFactory();
        return this;
    }
    function staticGet_instance() {
        if (::RendererInitializedStupidTimerFactory.jclinitstate[0] != 3) {
            ::jclinit(::RendererInitializedStupidTimerFactory);
            if (!("RendererInitializedStupidTimerFactory.instance" in ::jstatic)) {
                ::jstatic["RendererInitializedStupidTimerFactory.instance"] <- null;
                ::jstatic["RendererInitializedStupidTimerFactory.instance"] <- ::StupidTimer().jinit_StupidTimer_0();
            }
        }
        return ::jstatic["RendererInitializedStupidTimerFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::RendererInitializedStupidTimerFactory.jclinitstate[0] != 3) ::jclinit(::RendererInitializedStupidTimerFactory);
        ::jstatic["RendererInitializedStupidTimerFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::RendererInitializedStupidTimerFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::RendererInitializedStupidTimerFactory.staticGet_instance();
    }
}


