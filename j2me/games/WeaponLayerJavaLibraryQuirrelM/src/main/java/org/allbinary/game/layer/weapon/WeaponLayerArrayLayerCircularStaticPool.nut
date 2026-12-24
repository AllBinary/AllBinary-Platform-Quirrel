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

::WeaponLayerArrayLayerCircularStaticPool <- class(::JObject) {
    static jclassname = "WeaponLayerArrayLayerCircularStaticPool";
    static jpackage = "org.allbinary.game.layer.weapon";
    static jinterfaces = " ";
    static jclinitstate = [0, "WeaponLayerArrayLayerCircularStaticPool"];
    MAX = 0;
    circularIndexUtil = null;
    WEAPONLAYER_ARRAY = null;
    TWO_WEAPONLAYER_ARRAY = null;
    THREE_WEAPONLAYER_ARRAY = null;

    function initFields_WeaponLayerArrayLayerCircularStaticPool() {
        this.MAX = 5;
        this.circularIndexUtil = ::CircularIndexUtil.createInstance_1(this.MAX);
        this.WEAPONLAYER_ARRAY = ::jnewarray(::jint(this.MAX * 2), null);
        this.TWO_WEAPONLAYER_ARRAY = ::jnewarray(this.MAX, null);
        this.THREE_WEAPONLAYER_ARRAY = ::jnewarray(this.MAX, null);
    }

    function jinit_WeaponLayerArrayLayerCircularStaticPool_0() {
        if (::WeaponLayerArrayLayerCircularStaticPool.jclinitstate[0] != 3) ::jclinit(::WeaponLayerArrayLayerCircularStaticPool);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_WeaponLayerArrayLayerCircularStaticPool();
        return this;
    }
    function staticGet_instance() {
        if (::WeaponLayerArrayLayerCircularStaticPool.jclinitstate[0] != 3) {
            ::jclinit(::WeaponLayerArrayLayerCircularStaticPool);
            if (!("WeaponLayerArrayLayerCircularStaticPool.instance" in ::jstatic)) {
                ::jstatic["WeaponLayerArrayLayerCircularStaticPool.instance"] <- null;
                ::jstatic["WeaponLayerArrayLayerCircularStaticPool.instance"] <- ::WeaponLayerArrayLayerCircularStaticPool().jinit_WeaponLayerArrayLayerCircularStaticPool_0();
            }
        }
        return ::jstatic["WeaponLayerArrayLayerCircularStaticPool.instance"];
    }
    function staticSet_instance(value) {
        if (::WeaponLayerArrayLayerCircularStaticPool.jclinitstate[0] != 3) ::jclinit(::WeaponLayerArrayLayerCircularStaticPool);
        ::jstatic["WeaponLayerArrayLayerCircularStaticPool.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::WeaponLayerArrayLayerCircularStaticPool, ["instance"]);
    }
    

    function getInstance_0() {
        return ::WeaponLayerArrayLayerCircularStaticPool.staticGet_instance();
    }
    

    function init_0() {
        for (local index = 0; (index < this.MAX); index++) {
            this.WEAPONLAYER_ARRAY[index] = ::jnewarray(1, null);
            this.TWO_WEAPONLAYER_ARRAY[index] = ::jnewarray(2, null);
            this.THREE_WEAPONLAYER_ARRAY[index] = ::jnewarray(3, null);
        }
        this.WEAPONLAYER_ARRAY = this.WEAPONLAYER_ARRAY;
        this.TWO_WEAPONLAYER_ARRAY = this.TWO_WEAPONLAYER_ARRAY;
        this.THREE_WEAPONLAYER_ARRAY = this.THREE_WEAPONLAYER_ARRAY;
    }
    

    function getWeaponLayerArrays_1(size) {
        if ((size == 1)) {
            return this.WEAPONLAYER_ARRAY;
        } else if ((size == 2)) {
            return this.TWO_WEAPONLAYER_ARRAY;
        } else if ((size == 3)) {
            return this.THREE_WEAPONLAYER_ARRAY;
        }
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function getInstanceArray_1(size) {
        local weaponLayerArray = this.getWeaponLayerArrays_1(size)[this.circularIndexUtil.getIndex_0()];
        this.circularIndexUtil.next_0();
        return weaponLayerArray;
    }
}


