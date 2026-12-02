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
// package org.allbinary.game.layer.weapon

::WeaponLayer <- class(::MultiPlayerGameLayer) {
    static jclassname = "WeaponLayer";
    static jpackage = "org.allbinary.game.layer.weapon";
    static jinterfaces = " TickableInterface ";
    animationInterface = null;
    initAnimationInterface = null;
    destroyedAnimationInterface = null;
    sourceLayerInterface = null;
    totalDamage = 0;
    initDamage = 0;
    destroyed = false;
    scoreableInterface = null;
    movement = null;
    weaponProperties = null;
    multiPlayerType = 0;
    collidableWeaponBehavior = null;

    function initFields_WeaponLayer() {
        this.animationInterface = ::NullAnimationFactory.getFactoryInstance_0().getInstance_1(0);
        ;
        ;
        this.sourceLayerInterface = ::AllBinaryLayer.staticGet_NULL_ALLBINARY_LAYER();
        this.totalDamage = 0;
        this.initDamage = 0;
        this.destroyed = true;
        this.scoreableInterface = ::NoScoreable.getInstance_0();
        ;
        this.weaponProperties = ::WeaponProperties.staticGet_NULL_WEAPON_PROPERTIES();
        ;
        this.collidableWeaponBehavior = ::CollidableWeaponBehavior.getNullInstance_0();
    }
    

    function jinit_WeaponLayer_8(name, remoteInfo, multiPlayerType, movement, animationInterface, destroyedAnimationInterface, rectangle, viewPosition) {
        ::MultiPlayerGameLayer.jinit_MultiPlayerGameLayer_5.call(this, remoteInfo, ::BasicGroupFactory.getInstance_0().NONE_ARRAY, name, rectangle, viewPosition);
        this.initFields_WeaponLayer();
        this.initAnimationInterface = animationInterface;
        this.setAnimationInterface_1(animationInterface);
        this.destroyedAnimationInterface = destroyedAnimationInterface;
        this.movement = movement;
        this.multiPlayerType = multiPlayerType;
        return this;
    }
    

    function setCollidableInferface_1(collidableInferface) {
        ::MultiPlayerGameLayer.setCollidableInferface_1.call(this, collidableInferface);
        this.collidableWeaponBehavior = this.getCollidableInferface_0();
    }
    

    function initXYZ_3(x, y, z) {
        this.x = x;
        this.y = y;
        this.z = z;
    }
    

    function init_5(sourceLayerInterface, angle, otherAngle, weaponProperties, scoreable) {
        this.setWeaponPropertiesP_1(weaponProperties);
        this.setReadyForExplosion_1(false);
        this.setAnimationInterface_1(this.getInitAnimationInterfaceP_0());
        this.setOwnerLayerInterface_1(sourceLayerInterface);
        this.collidableWeaponBehavior.init_1(sourceLayerInterface);
        this.setGroupInterfaces_0();
        if ((scoreable != null)) {
            this.scoreableInterface = scoreable;
        }
        this.totalDamage = 0;
        this.initDamage = weaponProperties.getDamage_0();
        this.setDestroyed_1(false);
        this.movement.init_3(weaponProperties.getSpeed_0(), angle, otherAngle);
    }
    

    function setGroupInterfaces_0() {
        local basicGroupFactory = ::BasicGroupFactory.getInstance_0();
        if ((this.sourceLayerInterface.getGroupInterface_0()[0] == basicGroupFactory.ENEMY)) {
            this.setGroupInterface_1(basicGroupFactory.ENEMY_ARRAY);
        } else {
            this.setGroupInterface_1(this.sourceLayerInterface.getGroupInterface_0());
        }
    }
    

    function processTick_1(allBinaryLayerManager) {
        if ((this.isExhausted_0() && !this.isDestroyed_0())) {
            if (this.isReadyForExplosion_0()) {
                local indexedAnimationInterface = this.getAnimationInterface_0();
                local currentFrame = indexedAnimationInterface.getFrame_0();
                if ((currentFrame < ::jint(indexedAnimationInterface.getAnimationSize_0() - 1))) {
                    indexedAnimationInterface.nextFrame_0();
                } else {
                    this.setDestroyed_1(true);
                }
            } else {
                local collidableWeaponBehavior = this.getCollidableInferface_0();
                if (collidableWeaponBehavior.isCollided_0()) {
                    this.setAnimationInterface_1(this.destroyedAnimationInterface);
                    this.getMovement_0().stop_0();
                    this.setReadyForExplosion_1(true);
                } else {
                    this.setDestroyed_1(true);
                }
            }
        }
        this.movement.process_1(this);
        this.totalDamage = ::jint(this.totalDamage + ::jint(this.weaponProperties.getDissipation_0()));
    }
    

    function isDestroyed_0() {
        return this.destroyed;
    }
    

    function damage_2(damage, damageType) {
        this.totalDamage = ::jint(this.totalDamage + ::jint(damage * damage));
    }
    

    function givePoints_1(total) {
        this.scoreableInterface.addPoints_1(::jint(::GameConfigurationUtil.getInstance_0().getCompetitionValue_0() * total));
    }
    

    function isExhausted_0() {
        if (((this.totalDamage > this.getInitDamage_0()) || (this.totalDamage < 0))) {
            return true;
        } else {
            return false;
        }
    }
    

    function getDamage_1(damageType) {
        if (!this.isExhausted_0()) {
            local total = ::jint(this.getInitDamage_0() - this.totalDamage);
            this.givePoints_1(total);
            return total;
        }
        return 0;
    }
    

    function setDestroyed_1(destroyed) {
        this.destroyed = destroyed;
        if (this.isDestroyed_0()) {
            this.scoreableInterface = ::NoScoreable.getInstance_0();
            ::DestroyedLayerProcessor.getInstance_0().add_1(this);
        }
    }
    

    function getInitDamage_0() {
        return this.initDamage;
    }
    

    function setAnimationInterface_1(animationInterface) {
        this.animationInterface = animationInterface;
    }
    

    function getAnimationInterface_0() {
        return this.animationInterface;
    }
    

    function getInitAnimationInterfaceP_0() {
        return this.initAnimationInterface;
    }
    

    function setInitAnimationInterfaceP_1(initAnimationInterface) {
        this.initAnimationInterface = initAnimationInterface;
    }
    

    function getDestroyedAnimationInterface_0() {
        return this.destroyedAnimationInterface;
    }
    

    function getOwnerLayerInterface_0() {
        return this.sourceLayerInterface;
    }
    

    function setOwnerLayerInterface_1(sourceLayerInterface) {
        this.sourceLayerInterface = sourceLayerInterface;
    }
    

    function paint_1(graphics) {
        local viewPosition = this.getViewPosition_0();
        this.animationInterface.paintXY_3(graphics, ::jint(viewPosition.getX_0() - this.getHalfWidth_0()), ::jint(viewPosition.getY_0() - this.getHalfHeight_0()));
    }
    

    function paintThreed_1(graphics) {
        local viewPosition = this.getViewPosition_0();
        this.animationInterface.paintThreedXYZ_4(graphics, ::jint(viewPosition.getX_0() - this.getHalfWidth_0()), ::jint(viewPosition.getY_0() - this.getHalfHeight_0()), ::jint(viewPosition.getZ_0() - this.getHalfDepth_0()));
    }
    

    function getMovement_0() {
        return this.movement;
    }
    

    function setMovement_1(movement) {
        this.movement = movement;
    }
    

    function getType_0() {
        return ::WeaponLayer.getStaticType_0();
    }
    

    function getStaticType_0() {
        return 0;
    }
    

    function getMultiPlayerType_0() {
        return this.multiPlayerType;
    }
    

    function setWeaponPropertiesP_1(weaponProperties) {
        this.weaponProperties = weaponProperties;
    }
    

    function getWeaponPropertiesP_0() {
        return this.weaponProperties;
    }
    

    function implmentsTickableInterface_0() {
        return true;
    }
    

    function set_1(gl) {
        this.initAnimationInterface.set_1(gl);
    }
}


