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
// package org.allbinary.game.ag.layer.pickup.points

::PointsLayerCircularStaticPool <- class(::AllBinaryLayerCircularPool) {
    static jclassname = "PointsLayerCircularStaticPool";
    static jpackage = "org.allbinary.game.ag.layer.pickup.points";
    static jinterfaces = " ";

    function initFields_PointsLayerCircularStaticPool() {
    }
    

    function jinit_PointsLayerCircularStaticPool_2(allbinaryLayerFactoryInterface, total) {
        ::AllBinaryLayerCircularPool.jinit_AllBinaryLayerCircularPool_0.call(this);
        this.initFields_PointsLayerCircularStaticPool();
        ::AllBinaryLayerCircularPool.initAllBinaryLayerCircularPool_2.call(this, allbinaryLayerFactoryInterface, total);
        return this;
    }
    

    function visit_1(sourceLayerInterface) {
        local pointsLayer = this.getNextInstance_0();
        local scoreableInterface = sourceLayerInterface;
        pointsLayer.visit_1(scoreableInterface);
    }
}


