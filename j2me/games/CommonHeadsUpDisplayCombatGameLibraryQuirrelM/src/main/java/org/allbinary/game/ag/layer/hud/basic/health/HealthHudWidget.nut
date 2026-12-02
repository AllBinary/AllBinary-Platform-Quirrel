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
// package org.allbinary.game.ag.layer.hud.basic.health

::HealthHudWidget <- class(::BasicHud) {
    static jclassname = "HealthHudWidget";
    static jpackage = "org.allbinary.game.ag.layer.hud.basic.health";
    static jinterfaces = " PaintableInterface HealthListenerInterface ";
    healthScale = 0;
    animationInterface = null;
    healthInterface = null;
    max = 0;
    xArray = null;
    gameTickTimeDelayHelper = null;
    timeDelayHelper = null;
    slowBeatTimeDelayHelper = null;
    mediumBeatTimeDelayHelper = null;
    fastBeatTimeDelayHelper = null;

    function initFields_HealthHudWidget() {
        ;
        ;
        ;
        this.max = 0;
        ;
        this.gameTickTimeDelayHelper = ::GameTickTimeDelayHelperFactory.getInstance_0();
        this.timeDelayHelper = ::NoTimeDelayHelper.staticGet_SINGLETON();
        this.slowBeatTimeDelayHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(1280);
        this.mediumBeatTimeDelayHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(640);
        this.fastBeatTimeDelayHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(320);
    }
    

    function jinit_HealthHudWidget_4(animationInterface, healthInterface, location, direction) {
        ::BasicHud.jinit_BasicHud_4.call(this, location, direction, 2, ::BasicColorFactory.getInstance_0().WHITE);
        this.initFields_HealthHudWidget();
        this.animationInterface = animationInterface;
        this.healthInterface = healthInterface;
        this.healthInterface.addListener_1(this);
        this.healthScale = ::jint((::jint(this.healthInterface.getMaxHealth_0() / 6)) + 1);
        this.onHealthChange_0();
        this.updateMaxWidth = ::jint(healthInterface.getMaxHealth_0() * 16);
        this.updateMaxHeight = 16;
        this.xArray = ::jnewarray(30, 0);
        this.update_0();
        return this;
    }
    

    function update_0() {
        if ((this.xArray != null)) {
            for (local index = 0; (index < this.xArray.len()); index++) {
                this.xArray[index] = ::jint(this.getX_0() + (::jint(index * 16)));
            }
        }
    }
    

    function setX_1(x) {
        ::BasicHud.setX_1.call(this, x);
        this.update_0();
    }
    

    function onHealthChange_0() {
        this.max = (::jint(this.healthInterface.getHealth_0() / this.healthScale));
        this.timeDelayHelper = ::NoTimeDelayHelper.staticGet_SINGLETON();
        if (((this.max <= 1) && this.healthInterface.isAlive_0())) {
            this.max = 1;
            if ((::jint(this.healthScale - this.healthInterface.getHealth_0()) > ::jint((::jint(this.healthScale * 2)) / 3))) {
                this.timeDelayHelper = this.slowBeatTimeDelayHelper;
            } else if ((::jint(this.healthScale - this.healthInterface.getHealth_0()) > ::jint(this.healthScale / 3))) {
                this.timeDelayHelper = this.mediumBeatTimeDelayHelper;
            } else {
                this.timeDelayHelper = this.fastBeatTimeDelayHelper;
            }
        }
    }
    

    function paint_1(graphics) {
        this.myFontProcessor.process_1(graphics);
        for (local index = 0; (index < this.max); index++) {
            if (this.timeDelayHelper.isTime_1(this.gameTickTimeDelayHelper.startTime)) {
                this.animationInterface.paintXY_3(graphics, this.xArray[index], this.getY_0());
            }
        }
    }
    

    function paintThreed_1(graphics) {
    }
}


