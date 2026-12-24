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

::CollidableAlwaysPickupNeverCollideBehaviorFactory <- class(::CollidableBaseBehaviorFactory) {
    static jclassname = "CollidableAlwaysPickupNeverCollideBehaviorFactory";
    static jpackage = "org.allbinary.game.collision";
    static jinterfaces = " ";
    static jclinitstate = [0, "CollidableAlwaysPickupNeverCollideBehaviorFactory"];
    instance = null;

    function initFields_CollidableAlwaysPickupNeverCollideBehaviorFactory() {
        this.instance = ::CollidableAlwaysPickupNeverCollideBehavior().jinit_CollidableAlwaysPickupNeverCollideBehavior_0();
    }

    function jinit_CollidableAlwaysPickupNeverCollideBehaviorFactory_0() {
        if (::CollidableAlwaysPickupNeverCollideBehaviorFactory.jclinitstate[0] != 3) ::jclinit(::CollidableAlwaysPickupNeverCollideBehaviorFactory);
        ::CollidableBaseBehaviorFactory.jinit_CollidableBaseBehaviorFactory_0.call(this);
        this.initFields_CollidableAlwaysPickupNeverCollideBehaviorFactory();
        return this;
    }
    function staticGet_instanceC() {
        if (::CollidableAlwaysPickupNeverCollideBehaviorFactory.jclinitstate[0] != 3) {
            ::jclinit(::CollidableAlwaysPickupNeverCollideBehaviorFactory);
            if (!("CollidableAlwaysPickupNeverCollideBehaviorFactory.instanceC" in ::jstatic)) {
                ::jstatic["CollidableAlwaysPickupNeverCollideBehaviorFactory.instanceC"] <- null;
                ::jstatic["CollidableAlwaysPickupNeverCollideBehaviorFactory.instanceC"] <- ::CollidableAlwaysPickupNeverCollideBehaviorFactory().jinit_CollidableAlwaysPickupNeverCollideBehaviorFactory_0();
            }
        }
        return ::jstatic["CollidableAlwaysPickupNeverCollideBehaviorFactory.instanceC"];
    }
    function staticSet_instanceC(value) {
        if (::CollidableAlwaysPickupNeverCollideBehaviorFactory.jclinitstate[0] != 3) ::jclinit(::CollidableAlwaysPickupNeverCollideBehaviorFactory);
        ::jstatic["CollidableAlwaysPickupNeverCollideBehaviorFactory.instanceC"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::CollidableAlwaysPickupNeverCollideBehaviorFactory, ["instanceC"]);
    }
    

    function getInstance_0() {
        return ::CollidableAlwaysPickupNeverCollideBehaviorFactory.staticGet_instanceC();
    }
    

    function createBehavior_0() {
        return this.instance;
    }
}


