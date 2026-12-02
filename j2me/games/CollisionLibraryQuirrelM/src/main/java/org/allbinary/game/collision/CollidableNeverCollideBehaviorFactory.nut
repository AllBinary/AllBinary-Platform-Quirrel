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

::CollidableNeverCollideBehaviorFactory <- class(::CollidableBaseBehaviorFactory) {
    static jclassname = "CollidableNeverCollideBehaviorFactory";
    static jpackage = "org.allbinary.game.collision";
    static jinterfaces = " ";
    instance = null;

    function initFields_CollidableNeverCollideBehaviorFactory() {
        this.instance = ::CollidableNeverCollideBehavior().jinit_CollidableNeverCollideBehavior_1(false);
    }

    function jinit_CollidableNeverCollideBehaviorFactory_0() {
        ::CollidableBaseBehaviorFactory.jinit_CollidableBaseBehaviorFactory_0.call(this);
        this.initFields_CollidableNeverCollideBehaviorFactory();
        return this;
    }
    function staticGet_instanceC() {
        if (!("CollidableNeverCollideBehaviorFactory.instanceC" in ::jstatic)) {
            ::jstatic["CollidableNeverCollideBehaviorFactory.instanceC"] <- null;
            ::jstatic["CollidableNeverCollideBehaviorFactory.instanceC"] <- ::CollidableNeverCollideBehaviorFactory().jinit_CollidableNeverCollideBehaviorFactory_0();
        }
        return ::jstatic["CollidableNeverCollideBehaviorFactory.instanceC"];
    }
    function staticSet_instanceC(value) {
        ::jstatic["CollidableNeverCollideBehaviorFactory.instanceC"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::CollidableNeverCollideBehaviorFactory.staticGet_instanceC();
    }
    

    function createBehavior_0() {
        return this.instance;
    }
}


