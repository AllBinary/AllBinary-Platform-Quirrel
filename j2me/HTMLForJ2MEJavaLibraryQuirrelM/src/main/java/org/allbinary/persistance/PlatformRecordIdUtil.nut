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
// package org.allbinary.persistance

::PlatformRecordIdUtil <- class(::JObject) {
    static jclassname = "PlatformRecordIdUtil";
    static jpackage = "org.allbinary.persistance";
    static jinterfaces = " ";
    static jclinitstate = [0, "PlatformRecordIdUtil"];
    PLATFORM_SHORT_NAME = null;

    function initFields_PlatformRecordIdUtil() {
        this.PLATFORM_SHORT_NAME = "HTML";
    }

    function jinit_PlatformRecordIdUtil_0() {
        if (::PlatformRecordIdUtil.jclinitstate[0] != 3) ::jclinit(::PlatformRecordIdUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PlatformRecordIdUtil();
        return this;
    }
    function staticGet_instance() {
        if (::PlatformRecordIdUtil.jclinitstate[0] != 3) {
            ::jclinit(::PlatformRecordIdUtil);
            if (!("PlatformRecordIdUtil.instance" in ::jstatic)) {
                ::jstatic["PlatformRecordIdUtil.instance"] <- null;
                ::jstatic["PlatformRecordIdUtil.instance"] <- ::PlatformRecordIdUtil().jinit_PlatformRecordIdUtil_0();
            }
        }
        return ::jstatic["PlatformRecordIdUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::PlatformRecordIdUtil.jclinitstate[0] != 3) ::jclinit(::PlatformRecordIdUtil);
        ::jstatic["PlatformRecordIdUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::PlatformRecordIdUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::PlatformRecordIdUtil.staticGet_instance();
    }
    

    function getRecordId_2(abeClientInformation, baseRecordId) {
        return ::jcall(::StringMaker().jinit_StringMaker_0().append_1(abeClientInformation.toShortString_0()).append_1(::CommonSeps.getInstance_0().UNDERSCORE).append_1(this.PLATFORM_SHORT_NAME).append_1(baseRecordId), "toString_0");
    }
}


