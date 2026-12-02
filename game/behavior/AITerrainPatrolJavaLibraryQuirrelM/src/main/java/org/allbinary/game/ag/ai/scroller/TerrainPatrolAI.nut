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

::TerrainPatrolAI <- class(::PacePatrolAI) {
    static jclassname = "TerrainPatrolAI";
    static jpackage = "org.allbinary.game.ag.ai.scroller";
    static jinterfaces = " ";
    terrainEventListener = null;
    DOWN = null;
    CLIFF = null;

    function initFields_TerrainPatrolAI() {
        this.terrainEventListener = ::TerrainEventListener().jinit_TerrainEventListener_0();
        this.DOWN = ::AngleFactory.getInstance_0().DOWN;
        this.CLIFF = ::BasicTerrainInfo().jinit_BasicTerrainInfo_1(this.DOWN);
    }
    

    function jinit_TerrainPatrolAI_3(hashtable, ownerLayerInterface, gameInput) {
        ::PacePatrolAI.jinit_PacePatrolAI_3.call(this, hashtable, ownerLayerInterface, gameInput);
        this.initFields_TerrainPatrolAI();
        ::TerrainEventHandler.getInstance_1(ownerLayerInterface).addListener_1(this.terrainEventListener);
        this.terrainEventListener.onTerrainEvent_1(::TerrainEventCircularStaticPool.getInstance_0().getNext_1(this.CLIFF));
        return this;
    }
    

    function update_0() {
        ::PacePatrolAI.update_0.call(this);
        this.changeDirectionIfCliffReached_0();
    }
    

    function changeDirectionIfCliffReached_0() {
        local list = this.terrainEventListener.getList_0();
        local size = list.size_0();
        for (local index = 0; (index < size); index++) {
            local terrainEvent = list.removeAt_1(index);
            local basicTerrainInfo = terrainEvent.getBasicTerrainInfo_0();
            local angle = basicTerrainInfo.getAngle_0();
            if ((angle == this.DOWN)) {
                this.nextDirection_0();
                if (!this.isFollowLimitedByTerrain) {
                    this.logUtil.putF_3("Following Limited", this, "onTerrainEvent");
                    this.isFollowLimitedByTerrain = true;
                }
            }
        }
    }
}


