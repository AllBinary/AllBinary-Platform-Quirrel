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

::TopUBoundBounceAIFactory <- class(::JObject) {
    static jclassname = "TopUBoundBounceAIFactory";
    static jpackage = "org.allbinary.game.ag.ai";
    static jinterfaces = " ArtificialIntelligenceInterfaceFactoryInterface ";

    function initFields_TopUBoundBounceAIFactory() {
    }

    function jinit_TopUBoundBounceAIFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TopUBoundBounceAIFactory();
        return this;
    }
    

    function getInstance_3(hashtable, ownerLayerInterface, gameInput) {
        local velocityInterfaceCompositeInterface = ownerLayerInterface;
        local velocityInterface = velocityInterfaceCompositeInterface.getVelocityProperties_0();
        local maxDistancePerTick = ((velocityInterface.getMaxForwardVelocity_0() >> (velocityInterface.getVelocityXBasicDecimalP_0().getScaledFactor_0() & 31)));
        local halfWidth = ::jint(::jint(::jint(ownerLayerInterface.getWidth_0() * 2) + maxDistancePerTick) + 1);
        local halfHeight = ::jint(::jint(::jint(ownerLayerInterface.getHeight_0() * 2) + maxDistancePerTick) + 1);
        local point = ::PointFactory.getInstance_0().createXY_2(halfWidth, ::jint(halfHeight + 60));
        local displayInfo = ::DisplayInfoSingleton.getInstance_0();
        local rectangle = ::Rectangle().jinit_Rectangle_3(point, (::jint(::jint(displayInfo.getLastWidth_0() - halfWidth) - point.getX_0())), (::jint(::jint(displayInfo.getLastHeight_0() - halfHeight) - point.getY_0())));
        return ::BoundBounceAI().jinit_BoundBounceAI_4(ownerLayerInterface, gameInput, ::TopULayerBounds().jinit_TopULayerBounds_1(rectangle), ::ReverseVelocityBoundsVisitor().jinit_ReverseVelocityBoundsVisitor_1(ownerLayerInterface));
    }
}


