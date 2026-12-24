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
// package org.allbinary.game.combat

::CombatBaseBehavior <- class(::JObject) {
    static jclassname = "CombatBaseBehavior";
    static jpackage = "org.allbinary.game.combat";
    static jinterfaces = " ";
    static jclinitstate = [0, "CombatBaseBehavior"];
    damageableBaseBehavior = null;
    destroyableBaseBehavior = null;
    readyForExplosion = false;

    function initFields_CombatBaseBehavior() {
        ;
        ;
        ;
    }
    function staticGet_NULL_COMBAT_BEHAVIOR() {
        if (::CombatBaseBehavior.jclinitstate[0] != 3) {
            ::jclinit(::CombatBaseBehavior);
            if (!("CombatBaseBehavior.NULL_COMBAT_BEHAVIOR" in ::jstatic)) {
                ::jstatic["CombatBaseBehavior.NULL_COMBAT_BEHAVIOR"] <- null;
                ::jstatic["CombatBaseBehavior.NULL_COMBAT_BEHAVIOR"] <- ::CombatBaseBehavior().jinit_CombatBaseBehavior_2(::DamageableBaseBehavior.getInstance_0(), ::DestroyableBaseBehavior.getInstance_0());
            }
        }
        return ::jstatic["CombatBaseBehavior.NULL_COMBAT_BEHAVIOR"];
    }
    function staticSet_NULL_COMBAT_BEHAVIOR(value) {
        if (::CombatBaseBehavior.jclinitstate[0] != 3) ::jclinit(::CombatBaseBehavior);
        ::jstatic["CombatBaseBehavior.NULL_COMBAT_BEHAVIOR"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::CombatBaseBehavior, ["NULL_COMBAT_BEHAVIOR"]);
    }
    

    function jinit_CombatBaseBehavior_2(damageableBaseBehavior, destroyableBaseBehavior) {
        if (::CombatBaseBehavior.jclinitstate[0] != 3) ::jclinit(::CombatBaseBehavior);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CombatBaseBehavior();
        this.damageableBaseBehavior = damageableBaseBehavior;
        this.destroyableBaseBehavior = destroyableBaseBehavior;
        return this;
    }
    

    function getDamageableBaseBehavior_0() {
        return this.damageableBaseBehavior;
    }
    

    function getDestroyableBaseBehavior_0() {
        return this.destroyableBaseBehavior;
    }
    

    function isReadyForExplosion_0() {
        return this.readyForExplosion;
    }
    

    function setReadyForExplosion_1(readyForExplosion) {
        this.readyForExplosion = readyForExplosion;
    }
}


