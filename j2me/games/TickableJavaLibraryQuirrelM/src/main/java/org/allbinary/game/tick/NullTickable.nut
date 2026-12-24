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
// package org.allbinary.game.tick

::NullTickable <- class(::JObject) {
    static jclassname = "NullTickable";
    static jpackage = "org.allbinary.game.tick";
    static jinterfaces = " TickableInterface ";
    static jclinitstate = [0, "NullTickable"];
    NAME = null;

    function initFields_NullTickable() {
        this.NAME = "NulLTickable";
    }

    function jinit_NullTickable_0() {
        if (::NullTickable.jclinitstate[0] != 3) ::jclinit(::NullTickable);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_NullTickable();
        return this;
    }
    function staticGet_SINGLETON() {
        if (::NullTickable.jclinitstate[0] != 3) {
            ::jclinit(::NullTickable);
            if (!("NullTickable.SINGLETON" in ::jstatic)) {
                ::jstatic["NullTickable.SINGLETON"] <- null;
                ::jstatic["NullTickable.SINGLETON"] <- ::NullTickable().jinit_NullTickable_0();
            }
        }
        return ::jstatic["NullTickable.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::NullTickable.jclinitstate[0] != 3) ::jclinit(::NullTickable);
        ::jstatic["NullTickable.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NullTickable, ["SINGLETON"]);
    }
    

    function getInstance_0() {
        return ::NullTickable.staticGet_SINGLETON();
    }
    

    function processTick_1(allBinaryLayerManager) {
    }
    

    function getName_0() {
        return this.NAME;
    }
}


