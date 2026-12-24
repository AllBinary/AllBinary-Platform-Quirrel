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
// package org.allbinary.business.advertisement

::BottomLimiter <- class(::JObject) {
    static jclassname = "BottomLimiter";
    static jpackage = "org.allbinary.business.advertisement";
    static jinterfaces = " ";
    static jclinitstate = [0, "BottomLimiter"];
    bottom = 0;
    deltaY = 0;
    lower = 0;
    higher = 0;

    function initFields_BottomLimiter() {
        ;
        ;
        ;
        ;
    }
    function staticGet_instance() {
        if (::BottomLimiter.jclinitstate[0] != 3) {
            ::jclinit(::BottomLimiter);
            if (!("BottomLimiter.instance" in ::jstatic)) {
                ::jstatic["BottomLimiter.instance"] <- null;
                ::jstatic["BottomLimiter.instance"] <- ::BottomLimiter().jinit_BottomLimiter_0();
            }
        }
        return ::jstatic["BottomLimiter.instance"];
    }
    function staticSet_instance(value) {
        if (::BottomLimiter.jclinitstate[0] != 3) ::jclinit(::BottomLimiter);
        ::jstatic["BottomLimiter.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::BottomLimiter, ["instance"]);
    }
    

    function getInstance_0() {
        return ::BottomLimiter.staticGet_instance();
    }
    

    function jinit_BottomLimiter_0() {
        if (::BottomLimiter.jclinitstate[0] != 3) ::jclinit(::BottomLimiter);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BottomLimiter();
        return this;
    }
    

    function init_2(lower, higher) {
        this.lower = lower;
        this.higher = higher;
    }
    

    function update_0() {
        local displayInfo = ::DisplayInfoSingleton.getInstance_0();
        local gameAdState = ::GameAdStateFactory.getInstance_0().getCurrentInstance_0();
        if (gameAdState.isShowingAt_0()) {
            this.deltaY = this.higher;
        } else {
            this.deltaY = this.lower;
        }
        this.bottom = ::jint(displayInfo.getLastHeight_0() - this.deltaY);
    }
    

    function getDeltaY_0() {
        return this.deltaY;
    }
    

    function getBottom_0() {
        return this.bottom;
    }
}


