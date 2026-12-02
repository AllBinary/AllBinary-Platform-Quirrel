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
// package org.allbinary.game.combat.weapon

::SimpleWeaponProperties <- class(::JObject) {
    static jclassname = "SimpleWeaponProperties";
    static jpackage = "org.allbinary.game.combat.weapon";
    static jinterfaces = " ";
    damage = 0;
    dissipation = 0;
    range = 0;

    function initFields_SimpleWeaponProperties() {
        this.damage = 0;
        this.dissipation = 0;
        this.range = 0;
    }

    function jinit_SimpleWeaponProperties_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_SimpleWeaponProperties();
        return this;
    }
    

    function set_1(simpleWeaponProperties) {
        this.setDamage_1(simpleWeaponProperties.getDamage_0());
        this.setDissipation_1(simpleWeaponProperties.getDissipation_0());
        this.setRange_1(simpleWeaponProperties.getRange_0());
    }
    

    function setDamage_1(damage) {
        this.damage = damage;
    }
    

    function getDamage_0() {
        return this.damage;
    }
    

    function setDissipation_1(dissipation) {
        this.dissipation = dissipation;
    }
    

    function getDissipation_0() {
        return this.dissipation;
    }
    

    function getRange_0() {
        return this.range;
    }
    

    function setRange_1(range) {
        this.range = range;
    }
}


