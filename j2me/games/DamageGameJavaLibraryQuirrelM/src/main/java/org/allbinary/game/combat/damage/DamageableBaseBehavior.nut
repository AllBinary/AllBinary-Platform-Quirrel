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
// package org.allbinary.game.combat.damage

::DamageableBaseBehavior <- class(::JObject) {
    static jclassname = "DamageableBaseBehavior";
    static jpackage = "org.allbinary.game.combat.damage";
    static jinterfaces = " DamageableInterface ";
    static jclinitstate = [0, "DamageableBaseBehavior"];

    function initFields_DamageableBaseBehavior() {
    }

    function jinit_DamageableBaseBehavior_0() {
        if (::DamageableBaseBehavior.jclinitstate[0] != 3) ::jclinit(::DamageableBaseBehavior);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_DamageableBaseBehavior();
        return this;
    }
    function staticGet_instance() {
        if (::DamageableBaseBehavior.jclinitstate[0] != 3) {
            ::jclinit(::DamageableBaseBehavior);
            if (!("DamageableBaseBehavior.instance" in ::jstatic)) {
                ::jstatic["DamageableBaseBehavior.instance"] <- null;
                ::jstatic["DamageableBaseBehavior.instance"] <- ::DamageableBaseBehavior().jinit_DamageableBaseBehavior_0();
            }
        }
        return ::jstatic["DamageableBaseBehavior.instance"];
    }
    function staticSet_instance(value) {
        if (::DamageableBaseBehavior.jclinitstate[0] != 3) ::jclinit(::DamageableBaseBehavior);
        ::jstatic["DamageableBaseBehavior.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::DamageableBaseBehavior, ["instance"]);
    }
    

    function getInstance_0() {
        return ::DamageableBaseBehavior.staticGet_instance();
    }
    

    function getName_0() {
        return ::jcall(::jgetclass(this), "getName_0");
    }
    

    function damage_2(damage, damageType) {
    }
    

    function getDamage_1(damageType) {
        return 6000;
    }
}


