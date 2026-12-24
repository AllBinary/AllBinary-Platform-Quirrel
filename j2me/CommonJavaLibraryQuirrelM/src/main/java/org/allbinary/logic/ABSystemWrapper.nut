/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2026 AllBinary 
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
// package org.allbinary.logic

::ABSystemWrapper <- class(::JObject) {
    static jclassname = "ABSystemWrapper";
    static jpackage = "org.allbinary.logic";
    static jinterfaces = " ";
    static jclinitstate = [0, "ABSystemWrapper"];

    function initFields_ABSystemWrapper() {
    }

    function jinit_ABSystemWrapper_0() {
        if (::ABSystemWrapper.jclinitstate[0] != 3) ::jclinit(::ABSystemWrapper);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ABSystemWrapper();
        return this;
    }
    function staticGet_instance() {
        if (::ABSystemWrapper.jclinitstate[0] != 3) {
            ::jclinit(::ABSystemWrapper);
            if (!("ABSystemWrapper.instance" in ::jstatic)) {
                ::jstatic["ABSystemWrapper.instance"] <- null;
                ::jstatic["ABSystemWrapper.instance"] <- ::ABSystemWrapper().jinit_ABSystemWrapper_0();
            }
        }
        return ::jstatic["ABSystemWrapper.instance"];
    }
    function staticSet_instance(value) {
        if (::ABSystemWrapper.jclinitstate[0] != 3) ::jclinit(::ABSystemWrapper);
        ::jstatic["ABSystemWrapper.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ABSystemWrapper, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ABSystemWrapper.staticGet_instance();
    }
    

    function arraycopy_5(src, srcPos, dest, destPos, length) {
        ::System.arraycopy_5(src, srcPos, dest, destPos, length);
    }
    

    function currentTimeMillis_0() {
        return ::System.currentTimeMillis_0();
    }
}


