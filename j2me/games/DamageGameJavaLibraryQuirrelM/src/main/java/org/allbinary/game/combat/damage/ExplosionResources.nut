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

::ExplosionResources <- class(::JObject) {
    static jclassname = "ExplosionResources";
    static jpackage = "org.allbinary.game.combat.damage";
    static jinterfaces = " ";
    static jclinitstate = [0, "ExplosionResources"];
    EXPLOSION_90_RESOURCE = null;
    EXPLOSION_60_RESOURCE = null;
    HALF_EXPLOSION_RESOURCE = null;
    THIRD_EXPLOSION_RESOURCE = null;

    function initFields_ExplosionResources() {
        this.EXPLOSION_90_RESOURCE = "/explosion_sprite_90_by_90.png";
        this.EXPLOSION_60_RESOURCE = "/explosion_sprite_60_by_60.png";
        this.HALF_EXPLOSION_RESOURCE = "/explosion_sprite_30_by_30.png";
        this.THIRD_EXPLOSION_RESOURCE = "/explosion_sprite_15_by_15.png";
    }
    function staticGet_instance() {
        if (::ExplosionResources.jclinitstate[0] != 3) {
            ::jclinit(::ExplosionResources);
            if (!("ExplosionResources.instance" in ::jstatic)) {
                ::jstatic["ExplosionResources.instance"] <- null;
                ::jstatic["ExplosionResources.instance"] <- ::ExplosionResources().jinit_ExplosionResources_0();
            }
        }
        return ::jstatic["ExplosionResources.instance"];
    }
    function staticSet_instance(value) {
        if (::ExplosionResources.jclinitstate[0] != 3) ::jclinit(::ExplosionResources);
        ::jstatic["ExplosionResources.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ExplosionResources, ["instance"]);
    }
    

    function getInstance_0() {
        return ::ExplosionResources.staticGet_instance();
    }
    

    function jinit_ExplosionResources_0() {
        if (::ExplosionResources.jclinitstate[0] != 3) ::jclinit(::ExplosionResources);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ExplosionResources();
        return this;
    }
}


