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

::ReverseVelocityBoundsVisitor <- class(::JObject) {
    static jclassname = "ReverseVelocityBoundsVisitor";
    static jpackage = "org.allbinary.game.ag.ai";
    static jinterfaces = " BoundsVisitorInterface ";
    logUtil = null;
    velocityInterface = null;
    layerInterface = null;

    function initFields_ReverseVelocityBoundsVisitor() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        ;
    }
    

    function jinit_ReverseVelocityBoundsVisitor_1(layerInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ReverseVelocityBoundsVisitor();
        this.layerInterface = layerInterface;
        local velocityInterfaceCompositeInterface = layerInterface;
        this.velocityInterface = velocityInterfaceCompositeInterface.getVelocityProperties_0();
        return this;
    }
    

    function getX_0() {
        return this.layerInterface.getXP_0();
    }
    

    function getY_0() {
        return this.layerInterface.getYP_0();
    }
    

    function minX_0() {
        if ((this.velocityInterface.getVelocityXBasicDecimalP_0().getUnscaled_0() < 0)) {
            this.velocityInterface.getVelocityXBasicDecimalP_0().multiplyint_1(::jint(-1));
        }
    }
    

    function maxX_0() {
        if ((this.velocityInterface.getVelocityXBasicDecimalP_0().getUnscaled_0() > 0)) {
            this.velocityInterface.getVelocityXBasicDecimalP_0().multiplyint_1(::jint(-1));
        }
    }
    

    function minY_0() {
        if ((this.velocityInterface.getVelocityYBasicDecimalP_0().getUnscaled_0() < 0)) {
            this.velocityInterface.getVelocityYBasicDecimalP_0().multiplyint_1(::jint(-1));
        }
    }
    

    function maxY_0() {
        if ((this.velocityInterface.getVelocityYBasicDecimalP_0().getUnscaled_0() > 0)) {
            this.velocityInterface.getVelocityYBasicDecimalP_0().multiplyint_1(::jint(-1));
        }
    }
}


