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
// package org.allbinary

::ThreedResources <- class(::JObject) {
    static jclassname = "ThreedResources";
    static jpackage = "org.allbinary";
    static jinterfaces = " ";
    static jclinitstate = [0, "ThreedResources"];

    function initFields_ThreedResources() {
    }

    function jinit_ThreedResources_0() {
        if (::ThreedResources.jclinitstate[0] != 3) ::jclinit(::ThreedResources);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ThreedResources();
        return this;
    }
    function staticGet_threedResources() {
        if (::ThreedResources.jclinitstate[0] != 3) {
            ::jclinit(::ThreedResources);
            if (!("ThreedResources.threedResources" in ::jstatic)) {
                ::jstatic["ThreedResources.threedResources"] <- null;
                ::jstatic["ThreedResources.threedResources"] <- ::ThreedResources().jinit_ThreedResources_0();
            }
        }
        return ::jstatic["ThreedResources.threedResources"];
    }
    function staticSet_threedResources(value) {
        if (::ThreedResources.jclinitstate[0] != 3) ::jclinit(::ThreedResources);
        ::jstatic["ThreedResources.threedResources"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ThreedResources, ["threedResources"]);
    }
    

    function getThreedResources_0() {
        return ::ThreedResources.staticGet_threedResources();
    }
    

    function add_0() {
    }
}


