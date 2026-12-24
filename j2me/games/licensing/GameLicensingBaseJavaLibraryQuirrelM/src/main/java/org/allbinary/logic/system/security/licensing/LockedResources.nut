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
// package org.allbinary.logic.system.security.licensing

::LockedResources <- class(::JObject) {
    static jclassname = "LockedResources";
    static jpackage = "org.allbinary.logic.system.security.licensing";
    static jinterfaces = " ";
    static jclinitstate = [0, "LockedResources"];
    LOCKED_DEMO_GAME_FEATURE_RESOURCE = null;

    function initFields_LockedResources() {
        this.LOCKED_DEMO_GAME_FEATURE_RESOURCE = "/locked_demo_game_feature_64_by_64.png";
    }

    function jinit_LockedResources_0() {
        if (::LockedResources.jclinitstate[0] != 3) ::jclinit(::LockedResources);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LockedResources();
        return this;
    }
    function staticGet_instance() {
        if (::LockedResources.jclinitstate[0] != 3) {
            ::jclinit(::LockedResources);
            if (!("LockedResources.instance" in ::jstatic)) {
                ::jstatic["LockedResources.instance"] <- null;
                ::jstatic["LockedResources.instance"] <- ::LockedResources().jinit_LockedResources_0();
            }
        }
        return ::jstatic["LockedResources.instance"];
    }
    function staticSet_instance(value) {
        if (::LockedResources.jclinitstate[0] != 3) ::jclinit(::LockedResources);
        ::jstatic["LockedResources.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::LockedResources, ["instance"]);
    }
    

    function getInstance_0() {
        return ::LockedResources.staticGet_instance();
    }
}


