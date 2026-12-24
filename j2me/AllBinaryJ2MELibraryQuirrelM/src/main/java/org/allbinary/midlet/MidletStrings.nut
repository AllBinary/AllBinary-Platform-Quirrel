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
// package org.allbinary.midlet

::MidletStrings <- class(::JObject) {
    static jclassname = "MidletStrings";
    static jpackage = "org.allbinary.midlet";
    static jinterfaces = " ";
    static jclinitstate = [0, "MidletStrings"];
    COMMAND_ACTION = null;

    function initFields_MidletStrings() {
        this.COMMAND_ACTION = "commandAction";
    }

    function jinit_MidletStrings_0() {
        if (::MidletStrings.jclinitstate[0] != 3) ::jclinit(::MidletStrings);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MidletStrings();
        return this;
    }
    function staticGet_instance() {
        if (::MidletStrings.jclinitstate[0] != 3) {
            ::jclinit(::MidletStrings);
            if (!("MidletStrings.instance" in ::jstatic)) {
                ::jstatic["MidletStrings.instance"] <- null;
                ::jstatic["MidletStrings.instance"] <- ::MidletStrings().jinit_MidletStrings_0();
            }
        }
        return ::jstatic["MidletStrings.instance"];
    }
    function staticSet_instance(value) {
        if (::MidletStrings.jclinitstate[0] != 3) ::jclinit(::MidletStrings);
        ::jstatic["MidletStrings.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::MidletStrings, ["instance"]);
    }
    

    function getInstance_0() {
        return ::MidletStrings.staticGet_instance();
    }
}


