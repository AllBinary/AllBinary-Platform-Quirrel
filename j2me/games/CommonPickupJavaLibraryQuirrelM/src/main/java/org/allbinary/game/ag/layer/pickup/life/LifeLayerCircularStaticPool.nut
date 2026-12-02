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
// package org.allbinary.game.ag.layer.pickup.life

::LifeLayerCircularStaticPool <- class(::AllBinaryLayerCircularPool) {
    static jclassname = "LifeLayerCircularStaticPool";
    static jpackage = "org.allbinary.game.ag.layer.pickup.life";
    static jinterfaces = " ";

    function initFields_LifeLayerCircularStaticPool() {
    }
    

    function jinit_LifeLayerCircularStaticPool_2(allbinaryLayerFactoryInterface, total) {
        ::AllBinaryLayerCircularPool.jinit_AllBinaryLayerCircularPool_0.call(this);
        this.initFields_LifeLayerCircularStaticPool();
        ::AllBinaryLayerCircularPool.initAllBinaryLayerCircularPool_2.call(this, allbinaryLayerFactoryInterface, total);
        return this;
    }
    

    function visit_1(sourceLayerInterface) {
        local lifeLayer = this.getNextInstance_0();
        local lifeInterfaceCompositeInterface = sourceLayerInterface;
        local lifeInterface = lifeInterfaceCompositeInterface.getLifeInterface_0();
        lifeLayer.visit_1(lifeInterface);
    }
}


