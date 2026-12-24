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
// package org.allbinary.math

::AngleIncrementInfoFactory <- class(::JObject) {
    static jclassname = "AngleIncrementInfoFactory";
    static jpackage = "org.allbinary.math";
    static jinterfaces = " ";
    static jclinitstate = [0, "AngleIncrementInfoFactory"];
    angleIncrementInfo = null;

    function initFields_AngleIncrementInfoFactory() {
        this.angleIncrementInfo = ::jnewarray(::jint(::AngleFactory.getInstance_0().TOTAL_ANGLE), null);
    }

    function jinit_AngleIncrementInfoFactory_0() {
        if (::AngleIncrementInfoFactory.jclinitstate[0] != 3) ::jclinit(::AngleIncrementInfoFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AngleIncrementInfoFactory();
        return this;
    }
    function staticGet_instance() {
        if (::AngleIncrementInfoFactory.jclinitstate[0] != 3) {
            ::jclinit(::AngleIncrementInfoFactory);
            if (!("AngleIncrementInfoFactory.instance" in ::jstatic)) {
                ::jstatic["AngleIncrementInfoFactory.instance"] <- null;
                ::jstatic["AngleIncrementInfoFactory.instance"] <- ::AngleIncrementInfoFactory().jinit_AngleIncrementInfoFactory_0();
            }
        }
        return ::jstatic["AngleIncrementInfoFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::AngleIncrementInfoFactory.jclinitstate[0] != 3) ::jclinit(::AngleIncrementInfoFactory);
        ::jstatic["AngleIncrementInfoFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AngleIncrementInfoFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::AngleIncrementInfoFactory.staticGet_instance();
    }
    

    function getAt_1(angleIncrement) {
        local halfAngleIncrement = ((::jint(angleIncrement) >> (1 & 31)));
        local angleIncrementInfo = null;
        local angleIncrementInfoCanBeNull = this.angleIncrementInfo[halfAngleIncrement];
        if ((angleIncrementInfoCanBeNull == null)) {
            angleIncrementInfo = ::AngleIncrementInfo().jinit_AngleIncrementInfo_1(angleIncrement);
            this.angleIncrementInfo[halfAngleIncrement] = angleIncrementInfo;
            return angleIncrementInfo;
        } else {
            angleIncrementInfo = angleIncrementInfoCanBeNull;
        }
        return angleIncrementInfo;
    }
}


