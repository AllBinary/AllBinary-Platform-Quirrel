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

::Scoreable <- class(::JObject) {
    static jclassname = "Scoreable";
    static jpackage = "org.allbinary.game.score";
    static jinterfaces = " ScoreableInterface ";
    static jclinitstate = [0, "Scoreable"];
    points = 0;

    function initFields_Scoreable() {
        ;
    }
    function staticGet_ID() {
        if (::Scoreable.jclinitstate[0] != 3) {
            ::jclinit(::Scoreable);
            if (!("Scoreable.ID" in ::jstatic)) {
                ::jstatic["Scoreable.ID"] <- null;
                ::jstatic["Scoreable.ID"] <- ::SmallIntegerSingletonFactory.getInstance_0().getAt_1(3);
            }
        }
        return ::jstatic["Scoreable.ID"];
    }
    function staticSet_ID(value) {
        if (::Scoreable.jclinitstate[0] != 3) ::jclinit(::Scoreable);
        ::jstatic["Scoreable.ID"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::Scoreable, ["ID"]);
    }
    

    function jinit_Scoreable_1(points) {
        if (::Scoreable.jclinitstate[0] != 3) ::jclinit(::Scoreable);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Scoreable();
        this.points = points;
        return this;
    }
    

    function addPoints_1(points) {
        this.points = ::jint(this.points + points);
    }
    

    function removePoints_1(points) {
        this.points = ::jint(this.points - points);
    }
    

    function setPoints_1(points) {
        this.points = points;
    }
    

    function getPoints_0() {
        return this.points;
    }
}


