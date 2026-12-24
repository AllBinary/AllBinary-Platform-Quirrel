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
// package org.allbinary.game.score

::NoScoreable <- class(::Scoreable) {
    static jclassname = "NoScoreable";
    static jpackage = "org.allbinary.game.score";
    static jinterfaces = " ";
    static jclinitstate = [0, "NoScoreable"];

    function initFields_NoScoreable() {
    }
    function staticGet_SINGLETON() {
        if (::NoScoreable.jclinitstate[0] != 3) {
            ::jclinit(::NoScoreable);
            if (!("NoScoreable.SINGLETON" in ::jstatic)) {
                ::jstatic["NoScoreable.SINGLETON"] <- null;
                ::jstatic["NoScoreable.SINGLETON"] <- ::NoScoreable().jinit_NoScoreable_0();
            }
        }
        return ::jstatic["NoScoreable.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::NoScoreable.jclinitstate[0] != 3) ::jclinit(::NoScoreable);
        ::jstatic["NoScoreable.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NoScoreable, ["SINGLETON"]);
    }
    

    function getInstance_0() {
        return ::NoScoreable.staticGet_SINGLETON();
    }
    

    function jinit_NoScoreable_0() {
        if (::NoScoreable.jclinitstate[0] != 3) ::jclinit(::NoScoreable);
        ::Scoreable.jinit_Scoreable_1.call(this, 0);
        this.initFields_NoScoreable();
        return this;
    }
    

    function addPoints_1(points) {
    }
    

    function removePoints_1(points) {
    }
}


