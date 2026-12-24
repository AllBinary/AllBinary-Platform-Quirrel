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

::BasicWeaponPartCircularPool <- class(::JObject) {
    static jclassname = "BasicWeaponPartCircularPool";
    static jpackage = "org.allbinary.game.part.weapon";
    static jinterfaces = " ";
    static jclinitstate = [0, "BasicWeaponPartCircularPool"];
    basicWeaponPart = null;

    function initFields_BasicWeaponPartCircularPool() {
        this.basicWeaponPart = ::BasicWeaponPart.staticGet_NULL_BASIC_WEAPON_PART();
    }

    function jinit_BasicWeaponPartCircularPool_0() {
        if (::BasicWeaponPartCircularPool.jclinitstate[0] != 3) ::jclinit(::BasicWeaponPartCircularPool);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicWeaponPartCircularPool();
        return this;
    }
    function staticGet_NULL_BASIC_WEAPON_PART_CIRCULAR_POOL() {
        if (::BasicWeaponPartCircularPool.jclinitstate[0] != 3) {
            ::jclinit(::BasicWeaponPartCircularPool);
            if (!("BasicWeaponPartCircularPool.NULL_BASIC_WEAPON_PART_CIRCULAR_POOL" in ::jstatic)) {
                ::jstatic["BasicWeaponPartCircularPool.NULL_BASIC_WEAPON_PART_CIRCULAR_POOL"] <- null;
                ::jstatic["BasicWeaponPartCircularPool.NULL_BASIC_WEAPON_PART_CIRCULAR_POOL"] <- ::BasicWeaponPartCircularPool().jinit_BasicWeaponPartCircularPool_0();
            }
        }
        return ::jstatic["BasicWeaponPartCircularPool.NULL_BASIC_WEAPON_PART_CIRCULAR_POOL"];
    }
    function staticSet_NULL_BASIC_WEAPON_PART_CIRCULAR_POOL(value) {
        if (::BasicWeaponPartCircularPool.jclinitstate[0] != 3) ::jclinit(::BasicWeaponPartCircularPool);
        ::jstatic["BasicWeaponPartCircularPool.NULL_BASIC_WEAPON_PART_CIRCULAR_POOL"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::BasicWeaponPartCircularPool, ["NULL_BASIC_WEAPON_PART_CIRCULAR_POOL"]);
    }
    

    function init_1(basicWeaponPartFactoryInterface) {
        this.basicWeaponPart = basicWeaponPartFactoryInterface.getInstance_0();
    }
    

    function getInstance_4(sourceLayerInterface, weaponProperties, scoreableInterface, relativeRelationship) {
        this.basicWeaponPart.init_4(sourceLayerInterface, weaponProperties, scoreableInterface, relativeRelationship);
        return this.basicWeaponPart;
    }
}


