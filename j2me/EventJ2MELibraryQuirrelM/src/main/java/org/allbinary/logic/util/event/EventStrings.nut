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
// package org.allbinary.logic.util.event

::EventStrings <- class(::JObject) {
    static jclassname = "EventStrings";
    static jpackage = "org.allbinary.logic.util.event";
    static jinterfaces = " ";
    static jclinitstate = [0, "EventStrings"];
    PERFORMANCE_MESSAGE = null;
    TOTAL_LISTENERS = null;
    LISTENER_LABEL = null;
    FIRE_EVENT = null;

    function initFields_EventStrings() {
        this.PERFORMANCE_MESSAGE = "Use Custom onEvent Methods for needed optimization";
        this.TOTAL_LISTENERS = "Total Listeners: ";
        this.LISTENER_LABEL = " Listener: ";
        this.FIRE_EVENT = "fireEvent";
    }

    function jinit_EventStrings_0() {
        if (::EventStrings.jclinitstate[0] != 3) ::jclinit(::EventStrings);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_EventStrings();
        return this;
    }
    function staticGet_instance() {
        if (::EventStrings.jclinitstate[0] != 3) {
            ::jclinit(::EventStrings);
            if (!("EventStrings.instance" in ::jstatic)) {
                ::jstatic["EventStrings.instance"] <- null;
                ::jstatic["EventStrings.instance"] <- ::EventStrings().jinit_EventStrings_0();
            }
        }
        return ::jstatic["EventStrings.instance"];
    }
    function staticSet_instance(value) {
        if (::EventStrings.jclinitstate[0] != 3) ::jclinit(::EventStrings);
        ::jstatic["EventStrings.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::EventStrings, ["instance"]);
    }
    

    function getInstance_0() {
        return ::EventStrings.staticGet_instance();
    }
}


