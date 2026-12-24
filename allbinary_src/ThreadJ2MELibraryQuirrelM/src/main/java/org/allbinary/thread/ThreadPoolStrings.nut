/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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

::ThreadPoolStrings <- class(::JObject) {
    static jclassname = "ThreadPoolStrings";
    static jpackage = "org.allbinary.thread";
    static jinterfaces = " ";
    static jclinitstate = [0, "ThreadPoolStrings"];
    ADD_TASK = null;
    START_TASK = null;
    COMPLETE_TASK = null;

    function initFields_ThreadPoolStrings() {
        this.ADD_TASK = "addTask";
        this.START_TASK = "Started Task: ";
        this.COMPLETE_TASK = "Completed Task: ";
    }

    function jinit_ThreadPoolStrings_0() {
        if (::ThreadPoolStrings.jclinitstate[0] != 3) ::jclinit(::ThreadPoolStrings);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ThreadPoolStrings();
        return this;
    }
    function staticGet_instance() {
        if (::ThreadPoolStrings.jclinitstate[0] != 3) {
            ::jclinit(::ThreadPoolStrings);
            if (!("ThreadPoolStrings.instance" in ::jstatic)) {
                ::jstatic["ThreadPoolStrings.instance"] <- null;
                ::jstatic["ThreadPoolStrings.instance"] <- ::ThreadPoolStrings().jinit_ThreadPoolStrings_0();
            }
        }
        return ::jstatic["ThreadPoolStrings.instance"];
    }
    function staticSet_instance(value) {
        if (::ThreadPoolStrings.jclinitstate[0] != 3) ::jclinit(::ThreadPoolStrings);
        ::jstatic["ThreadPoolStrings.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ThreadPoolStrings, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ThreadPoolStrings.staticGet_instance();
    }
}


