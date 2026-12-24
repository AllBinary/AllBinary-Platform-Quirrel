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
// package org.allbinary.game.part.weapon

::BasicWeaponPart <- class(::JObject) {
    static jclassname = "BasicWeaponPart";
    static jpackage = "org.allbinary.game.part.weapon";
    static jinterfaces = " PartInterface SalvoInterface ";
    static jclinitstate = [0, "BasicWeaponPart"];
    animationInterface = null;
    ownerLayerInterface = null;
    weaponProperties = null;
    scoreableInterface = null;
    relativeRelationship = null;

    function initFields_BasicWeaponPart() {
        this.animationInterface = ::NullAnimationFactory.getFactoryInstance_0().getInstance_1(0);
        this.ownerLayerInterface = ::AllBinaryLayer.staticGet_NULL_ALLBINARY_LAYER();
        this.weaponProperties = ::WeaponProperties.staticGet_NULL_WEAPON_PROPERTIES();
        this.scoreableInterface = ::NoScoreable.getInstance_0();
        this.relativeRelationship = ::RelativeRelationship.staticGet_NULL_RELATIVE_RELATIONSHIP();
    }
    function staticGet_NULL_BASIC_WEAPON_PART() {
        if (::BasicWeaponPart.jclinitstate[0] != 3) {
            ::jclinit(::BasicWeaponPart);
            if (!("BasicWeaponPart.NULL_BASIC_WEAPON_PART" in ::jstatic)) {
                ::jstatic["BasicWeaponPart.NULL_BASIC_WEAPON_PART"] <- null;
                ::jstatic["BasicWeaponPart.NULL_BASIC_WEAPON_PART"] <- ::BasicWeaponPart.createBasicWeaponPart_1(::NullAnimationFactory.getFactoryInstance_0().getInstance_1(0));
            }
        }
        return ::jstatic["BasicWeaponPart.NULL_BASIC_WEAPON_PART"];
    }
    function staticSet_NULL_BASIC_WEAPON_PART(value) {
        if (::BasicWeaponPart.jclinitstate[0] != 3) ::jclinit(::BasicWeaponPart);
        ::jstatic["BasicWeaponPart.NULL_BASIC_WEAPON_PART"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::BasicWeaponPart, ["NULL_BASIC_WEAPON_PART"]);
    }
    

    function createBasicWeaponPart_1(animationInterface) {
        if (::BasicWeaponPart.jclinitstate[0] != 3) ::jclinit(::BasicWeaponPart);
        return ::BasicWeaponPart().jinit_BasicWeaponPart_5(animationInterface, ::AllBinaryLayer.staticGet_NULL_ALLBINARY_LAYER(), ::WeaponProperties.staticGet_NULL_WEAPON_PROPERTIES(), ::NoScoreable.getInstance_0(), ::RelativeRelationship.staticGet_NULL_RELATIVE_RELATIONSHIP());
    }
    

    function jinit_BasicWeaponPart_5(animationInterface, sourceLayerInterface, weaponProperties, scoreableInterface, relativeRelationship) {
        if (::BasicWeaponPart.jclinitstate[0] != 3) ::jclinit(::BasicWeaponPart);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicWeaponPart();
        this.init_4(sourceLayerInterface, weaponProperties, scoreableInterface, relativeRelationship);
        this.setAnimationInterface_1(animationInterface);
        return this;
    }
    

    function init_4(sourceLayerInterface, weaponProperties, scoreableInterface, relativeRelationship) {
        this.setOwnerLayerInterface_1(sourceLayerInterface);
        this.setWeaponProperties_1(weaponProperties);
        this.scoreableInterface = scoreableInterface;
        this.relativeRelationship = relativeRelationship;
    }
    

    function process_3(allbinaryLayerManager, angle, otherAngle) {
        this.processScore_5(allbinaryLayerManager, angle, otherAngle, this.getWeaponProperties_0(), this.scoreableInterface);
    }
    

    function processScore_5(allbinaryLayerManager, angle, otherAngle, weaponProperties, scoreableInterface) {
        throw ::Exception().jinit_Exception_1(::CommonStrings.getInstance_0().NOT_IMPLEMENTED);
    }
    

    function getOwnerLayerInterface_0() {
        return this.ownerLayerInterface;
    }
    

    function setOwnerLayerInterface_1(ownerLayerInterface) {
        this.ownerLayerInterface = ownerLayerInterface;
    }
    

    function getAnimationInterface_0() {
        return this.animationInterface;
    }
    

    function setAnimationInterface_1(animationInterface) {
        this.animationInterface = animationInterface;
    }
    

    function paint_1(graphics) {
        local viewPosition = this.getOwnerLayerInterface_0().getViewPosition_0();
        local viewX = viewPosition.getX_0();
        local viewY = viewPosition.getY_0();
        this.animationInterface.paintXY_3(graphics, viewX, viewY);
    }
    

    function paintThreed_1(graphics) {
    }
    

    function getWeaponProperties_0() {
        return this.weaponProperties;
    }
    

    function setWeaponProperties_1(weaponProperties) {
        this.weaponProperties = weaponProperties;
    }
}


