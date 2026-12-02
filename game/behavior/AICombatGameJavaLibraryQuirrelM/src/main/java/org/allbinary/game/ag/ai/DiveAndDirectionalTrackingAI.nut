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

::DiveAndDirectionalTrackingAI <- class(::BasicAI) {
    static jclassname = "DiveAndDirectionalTrackingAI";
    static jpackage = "org.allbinary.game.ag.ai";
    static jinterfaces = " TrackingEventListenerInterface DestroyedEventListenerInterface ";
    mathUtil = null;
    directionFactory = null;
    gameTickTimeDelayHelper = null;
    timeDelayHelper = null;
    list = null;
    directionalInterface = null;
    velocityInterface = null;
    directionToKeyMap = null;
    initialDropped = false;
    diveP = false;
    directionOfTarget = null;
    MIN_DISTANCE = 0;
    lastTrackingLayerInterface = null;
    artificialIntelligenceInterface = null;
    aiVistor = null;
    lastDirection = null;

    function initFields_DiveAndDirectionalTrackingAI() {
        this.mathUtil = ::MathUtil.getInstance_0();
        this.directionFactory = ::DirectionFactory.getInstance_0();
        this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
        this.timeDelayHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(500);
        this.list = ::BasicArrayListD().jinit_BasicArrayListD_0();
        ;
        ;
        this.directionToKeyMap = [::Canvas.staticGet_LEFT(), ::Canvas.staticGet_DOWN(), ::Canvas.staticGet_UP(), ::Canvas.staticGet_RIGHT()];
        this.initialDropped = false;
        this.diveP = false;
        this.directionOfTarget = ::Direction.getInstance_1(0);
        this.MIN_DISTANCE = 40;
        this.lastTrackingLayerInterface = ::AllBinaryLayer.staticGet_NULL_ALLBINARY_LAYER();
        ;
        ;
        this.lastDirection = ::DirectionFactory.getInstance_0().NO_DIRECTION;
    }
    

    function jinit_DiveAndDirectionalTrackingAI_4(ownerLayerInterface, artificialIntelligenceInterface, gameInput, visitor) {
        ::BasicAI.jinit_BasicAI_2.call(this, ownerLayerInterface, gameInput);
        this.initFields_DiveAndDirectionalTrackingAI();
        this.aiVistor = visitor;
        this.artificialIntelligenceInterface = artificialIntelligenceInterface;
        local directionalCompositeInterface = this.getOwnerLayerInterface_0();
        this.directionalInterface = directionalCompositeInterface.getDirectionalInterface_0();
        local velocityInterfaceCompositeInterface = this.getOwnerLayerInterface_0();
        this.velocityInterface = velocityInterfaceCompositeInterface.getVelocityProperties_0();
        ::DestroyedEventHandler.getInstance_0().addListenerInterface_1(this);
        this.init_0();
        return this;
    }
    

    function processAI_1(allBinaryLayerManager) {
        if (this.isBeyondTarget_0()) {
            this.init_0();
            this.velocityInterface.zero_0();
        }
        if (!this.diveP) {
            this.target_1(allBinaryLayerManager);
        } else {
            this.dive_0();
            this.attack_0();
        }
        this.list.clear_0();
    }
    

    function init_0() {
        this.diveP = false;
        this.directionOfTarget = ::DirectionFactory.getInstance_0().NOT_BORDERED_WITH;
        ::TrackingEventHandler.getInstance_0().addListenerInterface_1(this);
    }
    

    function target_1(allBinaryLayerManager) {
        if ((this.list.size_0() == 0)) {
            return;
        }
        local lastTrackingEvent = this.list.removeAt_1(0);
        this.lastTrackingLayerInterface = lastTrackingEvent.getLayerInterface_0();
        local layerInterface = this.lastTrackingLayerInterface;
        local ownerLayerInterface = this.getOwnerLayerInterface_0();
        local groupArray = layerInterface.getGroupInterface_0();
        local ownerGroupArray = ownerLayerInterface.getGroupInterface_0();
        if ((groupArray == ownerGroupArray)) {
            return;
        }
        local x = this.lastTrackingLayerInterface.getXP_0();
        local y = this.lastTrackingLayerInterface.getYP_0();
        local yDistance = ::jint(::jint(ownerLayerInterface.getYP_0() - y) - ownerLayerInterface.getHeight_0());
        local xDistance = ::jint(::jint(ownerLayerInterface.getXP_0() - x) - ownerLayerInterface.getWidth_0());
        local directionFactory = ::DirectionFactory.getInstance_0();
        if ((this.mathUtil.abs_1(yDistance) > this.mathUtil.abs_1(xDistance))) {
            if ((yDistance > this.MIN_DISTANCE)) {
                this.directionOfTarget = directionFactory.UP;
            } else if ((yDistance < ::jint(-this.MIN_DISTANCE))) {
                this.directionOfTarget = directionFactory.DOWN;
            }
        } else {
            if ((xDistance > this.MIN_DISTANCE)) {
                this.directionOfTarget = directionFactory.LEFT;
            } else if ((xDistance < ::jint(-this.MIN_DISTANCE))) {
                this.directionOfTarget = directionFactory.RIGHT;
            }
        }
        if ((!this.initialDropped && (this.directionOfTarget != directionFactory.NOT_BORDERED_WITH))) {
            this.drop_0();
        }
        if (this.initialDropped) {
            if (((this.directionOfTarget == directionFactory.UP) || (this.directionOfTarget == directionFactory.DOWN))) {
                this.verticalTargeting_1(x);
            } else if (((this.directionOfTarget == directionFactory.LEFT) || (this.directionOfTarget == directionFactory.RIGHT))) {
                this.horizontalTargeting_1(y);
            } else {
                this.artificialIntelligenceInterface.processAI_1(allBinaryLayerManager);
            }
        }
    }
    

    function verticalTargeting_1(x) {
        local ownerLayerInterface = this.getOwnerLayerInterface_0();
        if ((ownerLayerInterface.getXP_0() < x)) {
            this.moveRight_0();
        }
        if ((ownerLayerInterface.getXP_0() > x)) {
            this.moveLeft_0();
        }
        if (((ownerLayerInterface.getXP_0() > ::jint(x - 3)) && (ownerLayerInterface.getXP_0() < ::jint(x + 3)))) {
            this.setDive_0();
        }
    }
    

    function horizontalTargeting_1(y) {
        local ownerLayerInterface = this.getOwnerLayerInterface_0();
        if ((ownerLayerInterface.getYP_0() < y)) {
            this.moveDown_0();
        }
        if ((ownerLayerInterface.getYP_0() > y)) {
            this.moveUp_0();
        }
        if (((ownerLayerInterface.getYP_0() > ::jint(y - 3)) && (ownerLayerInterface.getYP_0() < ::jint(y + 3)))) {
            this.setDive_0();
        }
    }
    

    function setDive_0() {
        this.diveP = true;
        this.velocityInterface.zero_0();
        ::TrackingEventHandler.getInstance_0().removeListener_1(this);
    }
    

    function moveRight_0() {
        this.setLastDirection_1(this.directionFactory.RIGHT);
        this.directionalInterface.setFrameByDirection_1(this.lastDirection);
        this.aiVistor.visit_1(this);
    }
    

    function moveLeft_0() {
        this.setLastDirection_1(this.directionFactory.LEFT);
        this.directionalInterface.setFrameByDirection_1(this.lastDirection);
        this.aiVistor.visit_1(this);
    }
    

    function moveDown_0() {
        this.setLastDirection_1(this.directionFactory.DOWN);
        this.directionalInterface.setFrameByDirection_1(this.lastDirection);
        this.aiVistor.visit_1(this);
    }
    

    function moveUp_0() {
        this.setLastDirection_1(this.directionFactory.UP);
        this.directionalInterface.setFrameByDirection_1(this.lastDirection);
        this.aiVistor.visit_1(this);
    }
    

    function dive_0() {
        this.directionalInterface.setFrameByDirection_1(this.directionOfTarget);
        this.aiVistor.visit_1(this);
    }
    

    function attack_0() {
        ::BasicAI.processKeyAI_1.call(this, ::Canvas.staticGet_KEY_NUM1());
    }
    

    function drop_0() {
        if (this.timeDelayHelper.isTime_1(this.gameTickTimeDelayHelper.startTime)) {
            this.initialDropped = true;
            this.aiVistor.visit_1(this);
        }
    }
    

    function isBeyondTarget_0() {
        if ((this.directionOfTarget == this.directionFactory.DOWN)) {
            if ((this.getOwnerLayerInterface_0().getYP_0() > ::jint(this.lastTrackingLayerInterface.getYP_0() + this.MIN_DISTANCE))) {
                return true;
            } else {
                return false;
            }
        } else if ((this.directionOfTarget == this.directionFactory.UP)) {
            if ((this.getOwnerLayerInterface_0().getYP_0() < ::jint(this.lastTrackingLayerInterface.getYP_0() + this.MIN_DISTANCE))) {
                return true;
            } else {
                return false;
            }
        } else if ((this.directionOfTarget == this.directionFactory.RIGHT)) {
            if ((this.getOwnerLayerInterface_0().getXP_0() > ::jint(this.lastTrackingLayerInterface.getXP_0() + this.MIN_DISTANCE))) {
                return true;
            } else {
                return false;
            }
        } else if ((this.directionOfTarget == this.directionFactory.LEFT)) {
            if ((this.getOwnerLayerInterface_0().getXP_0() < ::jint(this.lastTrackingLayerInterface.getXP_0() + this.MIN_DISTANCE))) {
                return true;
            } else {
                return false;
            }
        } else {
            return false;
        }
    }
    

    function onEvent_1(eventObject) {
        ::ForcedLogUtil.log_2(::EventStrings.getInstance_0().PERFORMANCE_MESSAGE, this);
    }
    

    function onMovement_1(trackingEvent) {
        this.list.add_1(trackingEvent);
    }
    

    function onDestroyed_1(destroyedEvent) {
        if ((this.getOwnerLayerInterface_0() == destroyedEvent.getLayerInterface_0())) {
            ::TrackingEventHandler.getInstance_0().removeListener_1(this);
            ::DestroyedEventHandler.getInstance_0().removeListener_1(this);
        }
    }
    

    function setLastDirection_1(lastDirection) {
        this.lastDirection = lastDirection;
        local value = this.getLastDirection_0().getValue_0();
        if ((value < 4)) {
            ::BasicAI.setLastKey_1.call(this, this.directionToKeyMap[value]);
        }
    }
    

    function setLastKey_1(lastKey) {
        ::BasicAI.setLastKey_1.call(this, lastKey);
        if ((this.getLastKey_0() == ::Canvas.staticGet_LEFT())) {
            this.lastDirection = ::DirectionFactory.getInstance_0().LEFT;
        } else if ((this.getLastKey_0() == ::Canvas.staticGet_DOWN())) {
            this.lastDirection = ::DirectionFactory.getInstance_0().DOWN;
        } else if ((this.getLastKey_0() == ::Canvas.staticGet_UP())) {
            this.lastDirection = ::DirectionFactory.getInstance_0().UP;
        } else if ((this.getLastKey_0() == ::Canvas.staticGet_RIGHT())) {
            this.lastDirection = ::DirectionFactory.getInstance_0().RIGHT;
        }
    }
    

    function getLastDirection_0() {
        return this.lastDirection;
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::BasicAI.toString_0.call(this));
        stringBuffer.append_1(" LastDirection: ");
        stringBuffer.append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", this.getLastDirection_0()));
        return ::jcall(stringBuffer, "toString_0");
    }
}


