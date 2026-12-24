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

::GameTickTimeDelayHelperFactory <- class(::JObject) {
    static jclassname = "GameTickTimeDelayHelperFactory";
    static jpackage = "org.allbinary.time";
    static jinterfaces = " ";
    static jclinitstate = [0, "GameTickTimeDelayHelperFactory"];

    function initFields_GameTickTimeDelayHelperFactory() {
    }
    function staticGet_instance() {
        if (::GameTickTimeDelayHelperFactory.jclinitstate[0] != 3) {
            ::jclinit(::GameTickTimeDelayHelperFactory);
            if (!("GameTickTimeDelayHelperFactory.instance" in ::jstatic)) {
                ::jstatic["GameTickTimeDelayHelperFactory.instance"] <- null;
                ::jstatic["GameTickTimeDelayHelperFactory.instance"] <- ::GameTickTimeDelayHelper().jinit_GameTickTimeDelayHelper_1(::jint(-1));
            }
        }
        return ::jstatic["GameTickTimeDelayHelperFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::GameTickTimeDelayHelperFactory.jclinitstate[0] != 3) ::jclinit(::GameTickTimeDelayHelperFactory);
        ::jstatic["GameTickTimeDelayHelperFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GameTickTimeDelayHelperFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GameTickTimeDelayHelperFactory.staticGet_instance();
    }
    

    function jinit_GameTickTimeDelayHelperFactory_0() {
        if (::GameTickTimeDelayHelperFactory.jclinitstate[0] != 3) ::jclinit(::GameTickTimeDelayHelperFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GameTickTimeDelayHelperFactory();
        return this;
    }
}


