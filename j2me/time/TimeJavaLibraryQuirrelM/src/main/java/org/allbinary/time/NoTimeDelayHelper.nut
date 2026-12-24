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

::NoTimeDelayHelper <- class(::TimeDelayHelper) {
    static jclassname = "NoTimeDelayHelper";
    static jpackage = "org.allbinary.time";
    static jinterfaces = " ";
    static jclinitstate = [0, "NoTimeDelayHelper"];

    function initFields_NoTimeDelayHelper() {
    }
    function staticGet_SINGLETON() {
        if (::NoTimeDelayHelper.jclinitstate[0] != 3) {
            ::jclinit(::NoTimeDelayHelper);
            if (!("NoTimeDelayHelper.SINGLETON" in ::jstatic)) {
                ::jstatic["NoTimeDelayHelper.SINGLETON"] <- null;
                ::jstatic["NoTimeDelayHelper.SINGLETON"] <- ::NoTimeDelayHelper().jinit_NoTimeDelayHelper_0();
            }
        }
        return ::jstatic["NoTimeDelayHelper.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::NoTimeDelayHelper.jclinitstate[0] != 3) ::jclinit(::NoTimeDelayHelper);
        ::jstatic["NoTimeDelayHelper.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NoTimeDelayHelper, ["SINGLETON"]);
    }
    

    function jinit_NoTimeDelayHelper_0() {
        if (::NoTimeDelayHelper.jclinitstate[0] != 3) ::jclinit(::NoTimeDelayHelper);
        ::TimeDelayHelper.jinit_TimeDelayHelper_1.call(this, 0);
        this.initFields_NoTimeDelayHelper();
        return this;
    }
    

    function isTimeTNT_0() {
        return true;
    }
    

    function isTimeSinceTNT_1(delay) {
        return true;
    }
    

    function isTime_1(currentTime) {
        return true;
    }
    

    function isTimeSince_2(delay, currentTime) {
        return true;
    }
}


