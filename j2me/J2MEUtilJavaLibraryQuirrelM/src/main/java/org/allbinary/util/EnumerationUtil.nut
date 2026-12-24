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
// package org.allbinary.util

//ArkTs does not have this.  So this is for the ArkTs build.
::EnumerationUtil <- class(::JObject) {
    static jclassname = "EnumerationUtil";
    static jpackage = "org.allbinary.util";
    static jinterfaces = " ";
    static jclinitstate = [0, "EnumerationUtil"];

    function initFields_EnumerationUtil() {
    }

    function jinit_EnumerationUtil_0() {
        if (::EnumerationUtil.jclinitstate[0] != 3) ::jclinit(::EnumerationUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_EnumerationUtil();
        return this;
    }
    function staticGet_instance() {
        if (::EnumerationUtil.jclinitstate[0] != 3) {
            ::jclinit(::EnumerationUtil);
            if (!("EnumerationUtil.instance" in ::jstatic)) {
                ::jstatic["EnumerationUtil.instance"] <- null;
                ::jstatic["EnumerationUtil.instance"] <- ::EnumerationUtil().jinit_EnumerationUtil_0();
            }
        }
        return ::jstatic["EnumerationUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::EnumerationUtil.jclinitstate[0] != 3) ::jclinit(::EnumerationUtil);
        ::jstatic["EnumerationUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::EnumerationUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::EnumerationUtil.staticGet_instance();
    }
    

    function hasMoreElements_1(enumeration) {
        return enumeration.hasMoreElements_0();
    }
    

    function nextElement_1(enumeration) {
        return enumeration.nextElement_0();
    }
    

    function getAsArray_1(enumeration) {
        local basicArrayList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        while (this.hasMoreElements_1(enumeration)) {
            basicArrayList.add_1(this.nextElement_1(enumeration));
        }
        return basicArrayList.toArray_0();
    }
}


