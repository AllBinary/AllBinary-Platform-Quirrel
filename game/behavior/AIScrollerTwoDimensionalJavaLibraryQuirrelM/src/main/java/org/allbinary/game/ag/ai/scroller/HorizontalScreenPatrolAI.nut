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

::HorizontalScreenPatrolAI <- class(::BasicAI) {
    static jclassname = "HorizontalScreenPatrolAI";
    static jpackage = "org.allbinary.game.ag.ai.scroller";
    static jinterfaces = " ";
    static jclinitstate = [0, "HorizontalScreenPatrolAI"];
    keyDirection = 0;
    displayInfoSingleton = null;
    firingX = 0;
    firedIndex = 0;
    MAX_FIRE = 0;
    timeDelayHelper = null;
    secondaryPlayerQueue = null;
    sound = null;

    function initFields_HorizontalScreenPatrolAI() {
        this.keyDirection = ::Canvas.staticGet_LEFT();
        this.displayInfoSingleton = ::DisplayInfoSingleton.getInstance_0();
        this.firingX = this.displayInfoSingleton.getLastHalfWidth_0();
        this.firedIndex = 0;
        this.MAX_FIRE = 28;
        this.timeDelayHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(240);
        this.secondaryPlayerQueue = ::SecondaryPlayerQueueFactory.getInstance_0();
        ;
    }
    function staticGet_SOUND() {
        if (::HorizontalScreenPatrolAI.jclinitstate[0] != 3) {
            ::jclinit(::HorizontalScreenPatrolAI);
            if (!("HorizontalScreenPatrolAI.SOUND" in ::jstatic)) {
                ::jstatic["HorizontalScreenPatrolAI.SOUND"] <- null;
                ::jstatic["HorizontalScreenPatrolAI.SOUND"] <- ::SmallIntegerSingletonFactory.getInstance_0().getAt_1(433);
            }
        }
        return ::jstatic["HorizontalScreenPatrolAI.SOUND"];
    }
    function staticSet_SOUND(value) {
        if (::HorizontalScreenPatrolAI.jclinitstate[0] != 3) ::jclinit(::HorizontalScreenPatrolAI);
        ::jstatic["HorizontalScreenPatrolAI.SOUND"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::HorizontalScreenPatrolAI, ["SOUND"]);
    }
    

    function jinit_HorizontalScreenPatrolAI_3(hashtable, ownerLayerInterface, gameInput) {
        if (::HorizontalScreenPatrolAI.jclinitstate[0] != 3) ::jclinit(::HorizontalScreenPatrolAI);
        ::BasicAI.jinit_BasicAI_2.call(this, ownerLayerInterface, gameInput);
        this.initFields_HorizontalScreenPatrolAI();
        this.sound = hashtable.get_1(::HorizontalScreenPatrolAI.staticGet_SOUND());
        if ((this.sound == null)) {
            throw ::Exception().jinit_Exception_1("No Sound Provided!!");
        }
        return this;
    }
    

    function processAI_1(allBinaryLayerManager) {
        ::BasicAI.processKeyAI_1.call(this, this.keyDirection);
        if (this.timeDelayHelper.isTimeTNT_0()) {
            local layerInterface = this.getOwnerLayerInterface_0();
            local currentOwnerLayerX = layerInterface.getXP_0();
            if ((currentOwnerLayerX < ::jint(-layerInterface.getWidth_0()))) {
                local y = ::MyRandomFactory.getInstance_0().getAbsoluteNextIntAllowZero_1(50);
                layerInterface.setPosition_3(::jint(::jint(this.displayInfoSingleton.getLastWidth_0() + layerInterface.getWidth_0()) + 50), y, layerInterface.getZP_0());
                this.firedIndex = 0;
                this.firingX = ::jint(this.displayInfoSingleton.getLastHalfWidth_0() + ::MyRandomFactory.getInstance_0().getNextInt_1(this.displayInfoSingleton.getLastHalfWidth_0()));
                this.secondaryPlayerQueue.add_1(this.sound);
            }
            if (((currentOwnerLayerX < this.firingX) && (currentOwnerLayerX > ::jint(-layerInterface.getWidth_0())))) {
                ::BasicAI.processKeyAI_1.call(this, ::Canvas.staticGet_KEY_NUM1());
                local gameLayerManager = allBinaryLayerManager;
                local FIRE = ((::jint(gameLayerManager.getGameInfo_0().getCurrentLevel_0() + 12)) >> (2 & 31));
                if ((FIRE > this.MAX_FIRE)) {
                    FIRE = this.MAX_FIRE;
                }
                if ((this.firedIndex > FIRE)) {
                    this.firedIndex = 0;
                    this.firingX = ::Integer.staticGet_MIN_VALUE();
                }
                this.firedIndex += (this.firedIndex != 2147483647 ? 1 : -4294967295);
            }
        }
    }
    

    function nextDirection_0() {
    }
}


