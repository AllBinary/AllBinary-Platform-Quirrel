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

::PacePatrolAI <- class(::BasePatrolAI) {
    static jclassname = "PacePatrolAI";
    static jpackage = "org.allbinary.game.ag.ai.scroller";
    static jinterfaces = " TrackingEventListenerInterface ";
    trackingList = null;
    firingDistance = 0;
    isFollowLimitedByTerrain = false;

    function initFields_PacePatrolAI() {
        ;
        this.firingDistance = 0;
        this.isFollowLimitedByTerrain = false;
    }
    

    function jinit_PacePatrolAI_3(hashtable, ownerLayerInterface, gameInput) {
        ::BasePatrolAI.jinit_BasePatrolAI_3.call(this, hashtable, ownerLayerInterface, gameInput);
        this.initFields_PacePatrolAI();
        ::TrackingEventHandler.getInstance_0().addListenerInterface_1(this);
        this.trackingList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        return this;
    }
    

    function processAI_1(allBinaryLayerManager) {
        this.update_0();
        local direction = this.setFiringDirectionForTargetIfInRange_0();
        local directionFactory = ::DirectionFactory.getInstance_0();
        if ((direction == directionFactory.LEFT)) {
            if (((this.lastKeyDirection != this.keyDirection) || !this.isFollowLimitedByTerrain)) {
                ::BasePatrolAI.processKeyAI_1.call(this, ::Canvas.staticGet_LEFT());
            }
            this.keyDirection = ::Canvas.staticGet_LEFT();
            this.lastKeyDirection = this.keyDirection;
            this.xTotalDistance = 0;
            ::BasePatrolAI.processKeyAI_1.call(this, ::Canvas.staticGet_KEY_NUM1());
        } else if ((direction == directionFactory.RIGHT)) {
            if (((this.lastKeyDirection != this.keyDirection) || !this.isFollowLimitedByTerrain)) {
                ::BasePatrolAI.processKeyAI_1.call(this, ::Canvas.staticGet_RIGHT());
            }
            this.keyDirection = ::Canvas.staticGet_RIGHT();
            this.lastKeyDirection = this.keyDirection;
            this.xTotalDistance = 0;
            ::BasePatrolAI.processKeyAI_1.call(this, ::Canvas.staticGet_KEY_NUM1());
        } else {
            ::BasePatrolAI.processKeyAI_1.call(this, this.keyDirection);
        }
    }
    

    function setFiringDirectionForTargetIfInRange_0() {
        local directionFactory = ::DirectionFactory.getInstance_0();
        local ownerLayerInterface = this.getOwnerLayerInterface_0();
        local direction = directionFactory.NOT_BORDERED_WITH;
        local lastTrackingEvent = null;
        local lastTrackingLayerInterface = null;
        local directionCompositeInterface = null;
        local size = this.trackingList.size_0();
        for (local index = 0; (index < size); index++) {
            lastTrackingEvent = this.trackingList.get_1(0);
            lastTrackingLayerInterface = lastTrackingEvent.getLayerInterface_0();
            local x = lastTrackingLayerInterface.getXP_0();
            local y = lastTrackingLayerInterface.getYP_0();
            local yDistance = ::jint(::jint(ownerLayerInterface.getYP_0() - y) - ownerLayerInterface.getHeight_0());
            local xDistance = ::jint(::jint(ownerLayerInterface.getXP_0() - x) - ownerLayerInterface.getWidth_0());
            local absXDistance = ::Math.abs_1(xDistance);
            local absYDistance = ::Math.abs_1(yDistance);
            if ((absYDistance <= 100)) {
                if ((absXDistance < ::jint(this.getFiringDistance_0() / 2))) {
                    directionCompositeInterface = this.getOwnerLayerInterface_0();
                    if (((xDistance < 0) && (directionCompositeInterface.getDirection_0() == directionFactory.RIGHT))) {
                        direction = directionFactory.RIGHT;
                    } else if (((xDistance > 0) && (directionCompositeInterface.getDirection_0() == directionFactory.LEFT))) {
                        direction = directionFactory.LEFT;
                    }
                }
            }
        }
        return direction;
    }
    

    function disable_0() {
    }
    

    function onEvent_1(eventObject) {
        ::ForcedLogUtil.log_2(::EventStrings.getInstance_0().PERFORMANCE_MESSAGE, this);
    }
    

    function onMovement_1(trackingEvent) {
        this.trackingList.clear_0();
        this.trackingList.add_1(trackingEvent);
    }
    

    function getFiringDistance_0() {
        return this.firingDistance;
    }
    

    function setFiringDistance_1(firingDistance) {
        this.firingDistance = firingDistance;
    }
}


