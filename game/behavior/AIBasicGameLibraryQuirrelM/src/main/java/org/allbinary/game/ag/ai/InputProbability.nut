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
// package org.allbinary.game.ag.ai

::InputProbability <- class(::JObject) {
    static jclassname = "InputProbability";
    static jpackage = "org.allbinary.game.ag.ai";
    static jinterfaces = " ";
    static jclinitstate = [0, "InputProbability"];
    likelyhoodIntegerArray = null;
    repeatLikelyhoodIntegerArray = null;
    max = 0;
    timeDelayHelper = null;

    function initFields_InputProbability() {
        ;
        ;
        ;
        ;
    }
    function staticGet_INPUT_PROBABILITY() {
        if (::InputProbability.jclinitstate[0] != 3) {
            ::jclinit(::InputProbability);
            if (!("InputProbability.INPUT_PROBABILITY" in ::jstatic)) {
                ::jstatic["InputProbability.INPUT_PROBABILITY"] <- null;
                ::jstatic["InputProbability.INPUT_PROBABILITY"] <- ::SmallIntegerSingletonFactory.getInstance_0().getAt_1(0);
            }
        }
        return ::jstatic["InputProbability.INPUT_PROBABILITY"];
    }
    function staticSet_INPUT_PROBABILITY(value) {
        if (::InputProbability.jclinitstate[0] != 3) ::jclinit(::InputProbability);
        ::jstatic["InputProbability.INPUT_PROBABILITY"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::InputProbability, ["INPUT_PROBABILITY"]);
    }
    

    function jinit_InputProbability_4(likelyhoodIntegerArray, repeatLikelyhoodIntegerArray, max, timeDelayHelper) {
        if (::InputProbability.jclinitstate[0] != 3) ::jclinit(::InputProbability);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_InputProbability();
        this.likelyhoodIntegerArray = likelyhoodIntegerArray;
        this.repeatLikelyhoodIntegerArray = repeatLikelyhoodIntegerArray;
        this.max = max;
        this.timeDelayHelper = timeDelayHelper;
        return this;
    }
    

    function getLikelyhoodIntegerArray_0() {
        return this.likelyhoodIntegerArray;
    }
    

    function getRepeatLikelyhoodIntegerArray_0() {
        return this.repeatLikelyhoodIntegerArray;
    }
    

    function getMax_0() {
        return this.max;
    }
    

    function getTimeDelayHelper_0() {
        return this.timeDelayHelper;
    }
    

    function toHashtable_0() {
        local hashtable = ::StdUtil.getInstance_0().createHashtable_0();
        hashtable.put_2(::InputProbability.staticGet_INPUT_PROBABILITY(), this);
        return hashtable;
    }
}


