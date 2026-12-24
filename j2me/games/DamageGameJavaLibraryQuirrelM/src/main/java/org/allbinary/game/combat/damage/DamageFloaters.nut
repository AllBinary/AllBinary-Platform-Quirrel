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

::DamageFloaters <- class(::Paintable) {
    static jclassname = "DamageFloaters";
    static jpackage = "org.allbinary.game.combat.damage";
    static jinterfaces = " ";
    static jclinitstate = [0, "DamageFloaters"];

    function initFields_DamageFloaters() {
    }

    function jinit_DamageFloaters_0() {
        if (::DamageFloaters.jclinitstate[0] != 3) ::jclinit(::DamageFloaters);
        ::Paintable.jinit_Paintable_0.call(this);
        this.initFields_DamageFloaters();
        return this;
    }
    function staticGet_SINGLETON() {
        if (::DamageFloaters.jclinitstate[0] != 3) {
            ::jclinit(::DamageFloaters);
            if (!("DamageFloaters.SINGLETON" in ::jstatic)) {
                ::jstatic["DamageFloaters.SINGLETON"] <- null;
                ::jstatic["DamageFloaters.SINGLETON"] <- ::DamageFloaters().jinit_DamageFloaters_0();
            }
        }
        return ::jstatic["DamageFloaters.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::DamageFloaters.jclinitstate[0] != 3) ::jclinit(::DamageFloaters);
        ::jstatic["DamageFloaters.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::DamageFloaters, ["SINGLETON"]);
    }
    

    function getInstance_0() {
        return ::DamageFloaters.staticGet_SINGLETON();
    }
    

    function add_1(damage) {
    }
}


