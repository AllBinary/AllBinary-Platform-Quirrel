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
// package org.allbinary.game.ag.ai.scroller

::TimedFireAI <- class(::BasicAI) {
    static jclassname = "TimedFireAI";
    static jpackage = "org.allbinary.game.ag.ai.scroller";
    static jinterfaces = " ";
    static jclinitstate = [0, "TimedFireAI"];
    maxFireDelayTimeHelper = null;
    delay = 0;

    function initFields_TimedFireAI() {
        this.maxFireDelayTimeHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(0);
        ;
    }
    function staticGet_TIME() {
        if (::TimedFireAI.jclinitstate[0] != 3) {
            ::jclinit(::TimedFireAI);
            if (!("TimedFireAI.TIME" in ::jstatic)) {
                ::jstatic["TimedFireAI.TIME"] <- null;
                ::jstatic["TimedFireAI.TIME"] <- ::SmallIntegerSingletonFactory.getInstance_0().getAt_1(1);
            }
        }
        return ::jstatic["TimedFireAI.TIME"];
    }
    function staticSet_TIME(value) {
        if (::TimedFireAI.jclinitstate[0] != 3) ::jclinit(::TimedFireAI);
        ::jstatic["TimedFireAI.TIME"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TimedFireAI, ["TIME"]);
    }
    

    function jinit_TimedFireAI_3(delay, ownerLayerInterface, gameInput) {
        if (::TimedFireAI.jclinitstate[0] != 3) ::jclinit(::TimedFireAI);
        ::BasicAI.jinit_BasicAI_2.call(this, ownerLayerInterface, gameInput);
        this.initFields_TimedFireAI();
        this.delay = delay;
        return this;
    }
    

    function processAI_1(allBinaryLayerManager) {
        local timeFiredInterface = this.getOwnerLayerInterface_0();
        if ((this.maxFireDelayTimeHelper.isTime_1(::GameTickTimeDelayHelperFactory.getInstance_0().startTime) && ((timeFiredInterface.getLastFireTime_0() + this.maxFireDelayTimeHelper.delay) < this.maxFireDelayTimeHelper.getStartTime_0()))) {
            ::BasicAI.processKeyAI_1.call(this, ::Canvas.staticGet_KEY_NUM1());
            this.maxFireDelayTimeHelper.delay = this.delay;
        }
    }
}


