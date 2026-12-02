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
// package org.allbinary.game.combat.destroy

::DestroyableBaseBehavior <- class(::JObject) {
    static jclassname = "DestroyableBaseBehavior";
    static jpackage = "org.allbinary.game.combat.destroy";
    static jinterfaces = " DestroyableInterface ";

    function initFields_DestroyableBaseBehavior() {
    }

    function jinit_DestroyableBaseBehavior_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_DestroyableBaseBehavior();
        return this;
    }
    function staticGet_instance() {
        if (!("DestroyableBaseBehavior.instance" in ::jstatic)) {
            ::jstatic["DestroyableBaseBehavior.instance"] <- null;
            ::jstatic["DestroyableBaseBehavior.instance"] <- ::DestroyableBaseBehavior().jinit_DestroyableBaseBehavior_0();
        }
        return ::jstatic["DestroyableBaseBehavior.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["DestroyableBaseBehavior.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::DestroyableBaseBehavior.staticGet_instance();
    }
    

    function getName_0() {
        return ::jcall(::jgetclass(this), "getName_0");
    }
    

    function isDestroyed_0() {
        throw ::Exception().jinit_Exception_1(::CommonStrings.getInstance_0().NOT_IMPLEMENTED);
    }
    

    function setDestroyed_1(destroyed) {
    }
}


