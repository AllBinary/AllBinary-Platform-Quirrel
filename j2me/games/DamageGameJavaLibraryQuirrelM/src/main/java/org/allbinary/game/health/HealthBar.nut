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
// package org.allbinary.game.health

::HealthBar <- class(::Paintable) {
    static jclassname = "HealthBar";
    static jpackage = "org.allbinary.game.health";
    static jinterfaces = " HealthListenerInterface ";
    animationInterface = null;
    healthInterface = null;
    allbinaryLayer = null;

    function initFields_HealthBar() {
        ;
        ;
        ;
    }
    

    function jinit_HealthBar_4(layerInterface, healthInterface, animationInterface, direction) {
        ::Paintable.jinit_Paintable_0.call(this);
        this.initFields_HealthBar();
        this.allbinaryLayer = layerInterface;
        this.animationInterface = animationInterface;
        this.healthInterface = healthInterface;
        this.healthInterface.addListener_1(this);
        this.onHealthChange_0();
        return this;
    }
    

    function onHealthChange_0() {
        this.animationInterface.onHealthChange_1(::jint(::jint(this.healthInterface.getHealth_0() * this.allbinaryLayer.getWidth_0()) / this.healthInterface.getMaxHealth_0()));
    }
    

    function paint_1(graphics) {
        this.animationInterface.paintXY_3(graphics, 0, 0);
    }
    

    function paintThreed_1(graphics) {
        this.animationInterface.paintThreedXYZ_4(graphics, 0, 0, 0);
    }
}


