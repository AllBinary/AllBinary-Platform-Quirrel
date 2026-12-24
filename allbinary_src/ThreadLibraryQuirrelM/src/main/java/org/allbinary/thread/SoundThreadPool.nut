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
// package org.allbinary.thread

::SoundThreadPool <- class(::JObject) {
    static jclassname = "SoundThreadPool";
    static jpackage = "org.allbinary.thread";
    static jinterfaces = " ";
    static jclinitstate = [0, "SoundThreadPool"];

    function initFields_SoundThreadPool() {
    }

    function jinit_SoundThreadPool_0() {
        if (::SoundThreadPool.jclinitstate[0] != 3) ::jclinit(::SoundThreadPool);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_SoundThreadPool();
        return this;
    }
    function staticGet_instance() {
        if (::SoundThreadPool.jclinitstate[0] != 3) {
            ::jclinit(::SoundThreadPool);
            if (!("SoundThreadPool.instance" in ::jstatic)) {
                ::jstatic["SoundThreadPool.instance"] <- null;
                ::jstatic["SoundThreadPool.instance"] <- ::ThreadPool().jinit_ThreadPool_3("Sound", 1, ::ThreadPool.staticGet_NORMAL_PRIORITY());
            }
        }
        return ::jstatic["SoundThreadPool.instance"];
    }
    function staticSet_instance(value) {
        if (::SoundThreadPool.jclinitstate[0] != 3) ::jclinit(::SoundThreadPool);
        ::jstatic["SoundThreadPool.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::SoundThreadPool, ["instance"]);
    }
    

    function getInstance_0() {
        return ::SoundThreadPool.staticGet_instance();
    }
}


