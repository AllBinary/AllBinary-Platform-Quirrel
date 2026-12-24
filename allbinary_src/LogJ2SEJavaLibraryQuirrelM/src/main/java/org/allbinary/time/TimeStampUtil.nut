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
// package org.allbinary.time

//ActualPlatform
::TimeStampUtil <- class(::JObject) {
    static jclassname = "TimeStampUtil";
    static jpackage = "org.allbinary.time";
    static jinterfaces = " ";
    static jclinitstate = [0, "TimeStampUtil"];
    simpleDataFormat = null;

    function initFields_TimeStampUtil() {
        this.simpleDataFormat = ::SimpleDateFormat().jinit_SimpleDateFormat_1("yyyy-MM-dd HH:mm:ss.SSS");
    }
    function staticGet_instance() {
        if (::TimeStampUtil.jclinitstate[0] != 3) {
            ::jclinit(::TimeStampUtil);
            if (!("TimeStampUtil.instance" in ::jstatic)) {
                ::jstatic["TimeStampUtil.instance"] <- null;
                ::jstatic["TimeStampUtil.instance"] <- ::TimeStampUtil().jinit_TimeStampUtil_0();
            }
        }
        return ::jstatic["TimeStampUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::TimeStampUtil.jclinitstate[0] != 3) ::jclinit(::TimeStampUtil);
        ::jstatic["TimeStampUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TimeStampUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::TimeStampUtil.staticGet_instance();
    }
    

    function jinit_TimeStampUtil_0() {
        if (::TimeStampUtil.jclinitstate[0] != 3) ::jclinit(::TimeStampUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TimeStampUtil();
        return this;
    }
    

    function getAsString_0() {
        local calendar = ::Calendar.getInstance_0();
        local date = calendar.getTime_0();
        return this.simpleDataFormat.format_1(date);
    }
}


