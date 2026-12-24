/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.platform

::ThreedObjResources <- class(::JObject) {
    static jclassname = "ThreedObjResources";
    static jpackage = "org.platform";
    static jinterfaces = " ";
    static jclinitstate = [0, "ThreedObjResources"];
    hashtable = null;

    function initFields_ThreedObjResources() {
        this.hashtable = ::StdUtil.getInstance_0().createHashtable_0();
    }

    function jinit_ThreedObjResources_0() {
        if (::ThreedObjResources.jclinitstate[0] != 3) ::jclinit(::ThreedObjResources);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ThreedObjResources();
        return this;
    }
    function staticGet_instance() {
        if (::ThreedObjResources.jclinitstate[0] != 3) {
            ::jclinit(::ThreedObjResources);
            if (!("ThreedObjResources.instance" in ::jstatic)) {
                ::jstatic["ThreedObjResources.instance"] <- null;
                ::jstatic["ThreedObjResources.instance"] <- ::ThreedObjResources().jinit_ThreedObjResources_0();
            }
        }
        return ::jstatic["ThreedObjResources.instance"];
    }
    function staticSet_instance(value) {
        if (::ThreedObjResources.jclinitstate[0] != 3) ::jclinit(::ThreedObjResources);
        ::jstatic["ThreedObjResources.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ThreedObjResources, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ThreedObjResources.staticGet_instance();
    }
    

    function get_1(resourceName) {
        local resourceName2 = this.hashtable.get_1(resourceName);
        if ((resourceName2 != null)) {
            return resourceName2;
        }
        return resourceName;
    }
}


