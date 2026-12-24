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
// package org.allbinary.game.collision

::CollisionTypeFactory <- class(::JObject) {
    static jclassname = "CollisionTypeFactory";
    static jpackage = "org.allbinary.game.collision";
    static jinterfaces = " ";
    static jclinitstate = [0, "CollisionTypeFactory"];
    NONE = null;
    DAMAGE = null;
    PICKUP = null;
    COLLISION = null;

    function initFields_CollisionTypeFactory() {
        this.NONE = ::CollisionType().jinit_CollisionType_1("None");
        this.DAMAGE = ::CollisionType().jinit_CollisionType_1("Damage");
        this.PICKUP = ::CollisionType().jinit_CollisionType_1("Pickup");
        this.COLLISION = ::CollisionType().jinit_CollisionType_1("Collision");
    }

    function jinit_CollisionTypeFactory_0() {
        if (::CollisionTypeFactory.jclinitstate[0] != 3) ::jclinit(::CollisionTypeFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CollisionTypeFactory();
        return this;
    }
    function staticGet_SINGLETON() {
        if (::CollisionTypeFactory.jclinitstate[0] != 3) {
            ::jclinit(::CollisionTypeFactory);
            if (!("CollisionTypeFactory.SINGLETON" in ::jstatic)) {
                ::jstatic["CollisionTypeFactory.SINGLETON"] <- null;
                ::jstatic["CollisionTypeFactory.SINGLETON"] <- ::CollisionTypeFactory().jinit_CollisionTypeFactory_0();
            }
        }
        return ::jstatic["CollisionTypeFactory.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::CollisionTypeFactory.jclinitstate[0] != 3) ::jclinit(::CollisionTypeFactory);
        ::jstatic["CollisionTypeFactory.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::CollisionTypeFactory, ["SINGLETON"]);
    }
    

    function getInstance_0() {
        return ::CollisionTypeFactory.staticGet_SINGLETON();
    }
}


