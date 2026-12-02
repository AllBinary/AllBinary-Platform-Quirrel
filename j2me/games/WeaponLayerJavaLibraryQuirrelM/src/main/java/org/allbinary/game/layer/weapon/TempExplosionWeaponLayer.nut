// Generated Code Do Not Modify
// package org.allbinary.game.layer.weapon

::TempExplosionWeaponLayer <- class(::SimpleWeaponLayer) {
    static jclassname = "TempExplosionWeaponLayer";
    static jpackage = "org.allbinary.game.layer.weapon";
    static jinterfaces = " ";
    weaponProperties = null;
    timeDelayHelper = null;

    function initFields_TempExplosionWeaponLayer() {
        this.weaponProperties = ::WeaponProperties().jinit_WeaponProperties_5(-1, -1, 0, 1000, ::jshort(0));
        this.timeDelayHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(0);
    }
    

    function jinit_TempExplosionWeaponLayer_6(name, movement, animationInterface, rectangle, viewPosition, timeDelay) {
        ::SimpleWeaponLayer.jinit_SimpleWeaponLayer_8.call(this, name, ::RemoteInfo.staticGet_REMOTE_INFO(), ::jint(-1), movement, animationInterface, ::SimpleWeaponLayer.createDestroyed_0(), rectangle, viewPosition);
        this.initFields_TempExplosionWeaponLayer();
        this.timeDelayHelper.delay = timeDelay;
        return this;
    }
    

    function processTick_1(allBinaryLayerManager) {
        if (this.timeDelayHelper.isTime_1(::GameTickTimeDelayHelperFactory.getInstance_0().startTime)) {
            this.getCollidableInferface_0().collide_2(this, this);
            this.totalDamage = ::jint(this.getInitDamage_0() + 1);
        }
        ::SimpleWeaponLayer.processTick_1.call(this, allBinaryLayerManager);
    }
}


