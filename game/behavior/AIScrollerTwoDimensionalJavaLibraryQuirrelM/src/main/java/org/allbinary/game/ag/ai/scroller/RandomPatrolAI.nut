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

::RandomPatrolAI <- class(::BasePatrolAI) {
    static jclassname = "RandomPatrolAI";
    static jpackage = "org.allbinary.game.ag.ai.scroller";
    static jinterfaces = " ";
    changedDirection = false;

    function initFields_RandomPatrolAI() {
        this.changedDirection = true;
    }
    

    function jinit_RandomPatrolAI_3(hashtable, ownerLayerInterface, gameInput) {
        ::BasePatrolAI.jinit_BasePatrolAI_3.call(this, hashtable, ownerLayerInterface, gameInput);
        this.initFields_RandomPatrolAI();
        this.updateRandomDistance_0();
        return this;
    }
    

    function updateRandomDistance_0() {
        this.currentDistance = ::MyRandomFactory.getInstance_0().getAbsoluteNextInt_1(::jcall(this.maxDistance, "intValue_0"));
    }
    

    function processAI_1(allBinaryLayerManager) {
        ::BasePatrolAI.update_0.call(this);
        ::BasePatrolAI.processKeyAI_1.call(this, this.keyDirection);
        if (this.changedDirection) {
            ::BasePatrolAI.processKeyAI_1.call(this, ::Canvas.staticGet_KEY_NUM1());
            this.updateRandomDistance_0();
            this.changedDirection = false;
        }
    }
    

    function nextDirection_0() {
        ::BasePatrolAI.nextDirection_0.call(this);
        this.changedDirection = true;
    }
}


