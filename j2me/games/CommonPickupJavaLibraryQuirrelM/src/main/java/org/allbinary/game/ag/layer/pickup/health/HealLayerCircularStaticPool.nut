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
// package org.allbinary.game.ag.layer.pickup.health

::HealLayerCircularStaticPool <- class(::AllBinaryLayerCircularPool) {
    static jclassname = "HealLayerCircularStaticPool";
    static jpackage = "org.allbinary.game.ag.layer.pickup.health";
    static jinterfaces = " ";

    function initFields_HealLayerCircularStaticPool() {
    }
    

    function jinit_HealLayerCircularStaticPool_2(allbinaryLayerFactoryInterface, total) {
        ::AllBinaryLayerCircularPool.jinit_AllBinaryLayerCircularPool_0.call(this);
        this.initFields_HealLayerCircularStaticPool();
        ::AllBinaryLayerCircularPool.initAllBinaryLayerCircularPool_2.call(this, allbinaryLayerFactoryInterface, total);
        return this;
    }
    

    function visit_1(sourceLayerInterface) {
        local healLayer = this.getNextInstance_0();
        local healthInterfaceCompositeInterface = sourceLayerInterface;
        local healthInterface = healthInterfaceCompositeInterface.getHealthInterface_0();
        healLayer.visit_1(healthInterface);
    }
}


