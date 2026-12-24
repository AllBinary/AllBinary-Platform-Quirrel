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
// package org.allbinary

//AndroidToJ2ME
::J2SEUtil <- class(::JObject) {
    static jclassname = "J2SEUtil";
    static jpackage = "org.allbinary";
    static jinterfaces = " ";
    static jclinitstate = [0, "J2SEUtil"];

    function initFields_J2SEUtil() {
    }

    function jinit_J2SEUtil_0() {
        if (::J2SEUtil.jclinitstate[0] != 3) ::jclinit(::J2SEUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_J2SEUtil();
        return this;
    }
    function staticGet_instance() {
        if (::J2SEUtil.jclinitstate[0] != 3) {
            ::jclinit(::J2SEUtil);
            if (!("J2SEUtil.instance" in ::jstatic)) {
                ::jstatic["J2SEUtil.instance"] <- null;
                ::jstatic["J2SEUtil.instance"] <- ::J2SEUtil().jinit_J2SEUtil_0();
            }
        }
        return ::jstatic["J2SEUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::J2SEUtil.jclinitstate[0] != 3) ::jclinit(::J2SEUtil);
        ::jstatic["J2SEUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::J2SEUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::J2SEUtil.staticGet_instance();
    }
    

    function getHashMapAsArray_1(hashMap) {
        local objectArray = hashMap.keySet_0().toArray_0();
        return objectArray;
    }
    

    function getMapAsArray_1(map) {
        local objectArray = map.keySet_0().toArray_0();
        return objectArray;
    }
    

    function getSetAsArray_1(set) {
        local objectArray = set.toArray_0();
        return objectArray;
    }
}


