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
// package org.allbinary.game.ag.life

::HealthIncludingLifeBar <- class(::Paintable) {
    static jclassname = "HealthIncludingLifeBar";
    static jpackage = "org.allbinary.game.ag.life";
    static jinterfaces = " HealthListenerInterface ";
    animationInterface = null;
    life = null;
    healthInterface = null;
    allbinaryLayer = null;

    function initFields_HealthIncludingLifeBar() {
        ;
        ;
        ;
        ;
    }
    

    function createHealthIncludingLifeBar_5(layerInterface, life, healthInterface, location, direction) {
        return ::HealthIncludingLifeBar().jinit_HealthIncludingLifeBar_5(layerInterface, life, healthInterface, ::HealthBarTwodAnimation().jinit_HealthBarTwodAnimation_2(layerInterface, location), direction);
    }
    

    function jinit_HealthIncludingLifeBar_5(layerInterface, life, healthInterface, animationInterface, direction) {
        ::Paintable.jinit_Paintable_0.call(this);
        this.initFields_HealthIncludingLifeBar();
        this.allbinaryLayer = layerInterface;
        this.animationInterface = animationInterface;
        this.life = life;
        this.healthInterface = healthInterface;
        this.healthInterface.addListener_1(this);
        this.onHealthChange_0();
        return this;
    }
    

    function onHealthChange_0() {
        this.animationInterface.onHealthChange_1(::jint((::jint((::jint(this.healthInterface.getHealth_0() + (::jint(this.healthInterface.getMaxHealth_0() * ::jint(this.life.get_0()))))) * this.allbinaryLayer.getWidth_0())) / (::jint(this.healthInterface.getMaxHealth_0() + (::jint(this.healthInterface.getMaxHealth_0() * ::jint(this.life.getStartLives_0())))))));
    }
    

    function paint_1(graphics) {
        this.animationInterface.paintXY_3(graphics, 0, 0);
    }
    

    function paintThreed_1(graphics) {
        this.animationInterface.paintThreedXYZ_4(graphics, 0, 0, 0);
    }
}


