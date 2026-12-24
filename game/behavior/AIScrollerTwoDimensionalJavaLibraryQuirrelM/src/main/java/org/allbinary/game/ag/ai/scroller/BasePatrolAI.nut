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

::BasePatrolAI <- class(::BasicAI) {
    static jclassname = "BasePatrolAI";
    static jpackage = "org.allbinary.game.ag.ai.scroller";
    static jinterfaces = " ";
    static jclinitstate = [0, "BasePatrolAI"];
    maxDistance = null;
    currentDistance = 0;
    xTotalDistance = 0;
    lastKeyDirection = 0;
    keyDirection = 0;

    function initFields_BasePatrolAI() {
        ;
        ;
        ;
        this.lastKeyDirection = ::Canvas.staticGet_RIGHT();
        this.keyDirection = ::Canvas.staticGet_RIGHT();
    }
    function staticGet_MAX_DISTANCE() {
        if (::BasePatrolAI.jclinitstate[0] != 3) {
            ::jclinit(::BasePatrolAI);
            if (!("BasePatrolAI.MAX_DISTANCE" in ::jstatic)) {
                ::jstatic["BasePatrolAI.MAX_DISTANCE"] <- null;
                ::jstatic["BasePatrolAI.MAX_DISTANCE"] <- ::SmallIntegerSingletonFactory.getInstance_0().getAt_1(2);
            }
        }
        return ::jstatic["BasePatrolAI.MAX_DISTANCE"];
    }
    function staticSet_MAX_DISTANCE(value) {
        if (::BasePatrolAI.jclinitstate[0] != 3) ::jclinit(::BasePatrolAI);
        ::jstatic["BasePatrolAI.MAX_DISTANCE"] <- value;
        return value;
    };
    function staticGet_DIRECTION_ARRAY() {
        if (::BasePatrolAI.jclinitstate[0] != 3) {
            ::jclinit(::BasePatrolAI);
            if (!("BasePatrolAI.DIRECTION_ARRAY" in ::jstatic)) {
                ::jstatic["BasePatrolAI.DIRECTION_ARRAY"] <- null;
                ::jstatic["BasePatrolAI.DIRECTION_ARRAY"] <- ::SmallIntegerSingletonFactory.getInstance_0().getAt_1(3);
            }
        }
        return ::jstatic["BasePatrolAI.DIRECTION_ARRAY"];
    }
    function staticSet_DIRECTION_ARRAY(value) {
        if (::BasePatrolAI.jclinitstate[0] != 3) ::jclinit(::BasePatrolAI);
        ::jstatic["BasePatrolAI.DIRECTION_ARRAY"] <- value;
        return value;
    };
    function staticGet_FIRING_DISTANCE() {
        if (::BasePatrolAI.jclinitstate[0] != 3) {
            ::jclinit(::BasePatrolAI);
            if (!("BasePatrolAI.FIRING_DISTANCE" in ::jstatic)) {
                ::jstatic["BasePatrolAI.FIRING_DISTANCE"] <- null;
                ::jstatic["BasePatrolAI.FIRING_DISTANCE"] <- ::SmallIntegerSingletonFactory.getInstance_0().getAt_1(4);
            }
        }
        return ::jstatic["BasePatrolAI.FIRING_DISTANCE"];
    }
    function staticSet_FIRING_DISTANCE(value) {
        if (::BasePatrolAI.jclinitstate[0] != 3) ::jclinit(::BasePatrolAI);
        ::jstatic["BasePatrolAI.FIRING_DISTANCE"] <- value;
        return value;
    };
    function staticGet_SPEED() {
        if (::BasePatrolAI.jclinitstate[0] != 3) {
            ::jclinit(::BasePatrolAI);
            if (!("BasePatrolAI.SPEED" in ::jstatic)) {
                ::jstatic["BasePatrolAI.SPEED"] <- null;
                ::jstatic["BasePatrolAI.SPEED"] <- ::SmallIntegerSingletonFactory.getInstance_0().getAt_1(5);
            }
        }
        return ::jstatic["BasePatrolAI.SPEED"];
    }
    function staticSet_SPEED(value) {
        if (::BasePatrolAI.jclinitstate[0] != 3) ::jclinit(::BasePatrolAI);
        ::jstatic["BasePatrolAI.SPEED"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::BasePatrolAI, ["MAX_DISTANCE", "DIRECTION_ARRAY", "FIRING_DISTANCE", "SPEED"]);
    }
    

    function jinit_BasePatrolAI_3(hashtable, ownerLayerInterface, gameInput) {
        if (::BasePatrolAI.jclinitstate[0] != 3) ::jclinit(::BasePatrolAI);
        ::BasicAI.jinit_BasicAI_2.call(this, ownerLayerInterface, gameInput);
        this.initFields_BasePatrolAI();
        this.maxDistance = hashtable.get_1(::BasePatrolAI.staticGet_MAX_DISTANCE());
        this.currentDistance = ::jcall(this.maxDistance, "intValue_0");
        return this;
    }
    

    function update_0() {
        this.updateTotalDistance_0();
        this.changeDirectionIfReachedPacingAreaMax_0();
    }
    

    function updateTotalDistance_0() {
        local velocityInterfaceCompositeInterface = this.getOwnerLayerInterface_0();
        local velocityProperties = velocityInterfaceCompositeInterface.getVelocityProperties_0();
        this.xTotalDistance = ::jint(this.xTotalDistance + velocityProperties.getVelocityXBasicDecimalP_0().getScaled_0());
    }
    

    function changeDirectionIfReachedPacingAreaMax_0() {
        local mathUtil = ::MathUtil.getInstance_0();
        local totalDistance = mathUtil.abs_1(this.xTotalDistance);
        if ((totalDistance > this.currentDistance)) {
            this.nextDirection_0();
        }
    }
    

    function nextDirection_0() {
        if ((this.lastKeyDirection == ::Canvas.staticGet_LEFT())) {
            this.keyDirection = ::Canvas.staticGet_RIGHT();
            this.lastKeyDirection = this.keyDirection;
            this.xTotalDistance = 0;
        } else if ((this.lastKeyDirection == ::Canvas.staticGet_RIGHT())) {
            this.keyDirection = ::Canvas.staticGet_LEFT();
            this.lastKeyDirection = this.keyDirection;
            this.xTotalDistance = 0;
        }
    }
    

    function disable_0() {
    }
}


