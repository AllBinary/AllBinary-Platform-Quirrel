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
// package org.allbinary.game.ag.life

::Life <- class(::JObject) {
    static jclassname = "Life";
    static jpackage = "org.allbinary.game.ag.life";
    static jinterfaces = " LifeInterface ";
    static jclinitstate = [0, "Life"];
    lives = 0;
    startLives = 0;
    maxlives = 0;

    function initFields_Life() {
        ;
        ;
        ;
    }
    function staticGet_NO_LIFE() {
        if (::Life.jclinitstate[0] != 3) {
            ::jclinit(::Life);
            if (!("Life.NO_LIFE" in ::jstatic)) {
                ::jstatic["Life.NO_LIFE"] <- null;
                ::jstatic["Life.NO_LIFE"] <- ::Life.createLife_0();
            }
        }
        return ::jstatic["Life.NO_LIFE"];
    }
    function staticSet_NO_LIFE(value) {
        if (::Life.jclinitstate[0] != 3) ::jclinit(::Life);
        ::jstatic["Life.NO_LIFE"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::Life, ["NO_LIFE"]);
    }
    

    function createLife_0() {
        if (::Life.jclinitstate[0] != 3) ::jclinit(::Life);
        try {
            return ::Life().jinit_Life_2(::jshort(0), ::jshort(0));
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            throw ::RuntimeException().jinit_RuntimeException_0();
            } else {
                throw jcaught0;
            }
        }
    }
    

    function jinit_Life_2(lives, maxlives) {
        if (::Life.jclinitstate[0] != 3) ::jclinit(::Life);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Life();
        this.maxlives = maxlives;
        if ((lives > this.maxlives)) {
            throw ::Exception().jinit_Exception_1("To Many Lives");
        }
        this.lives = lives;
        this.startLives = lives;
        return this;
    }
    

    function get_0() {
        return this.lives;
    }
    

    function set_1(lives) {
        this.lives = lives;
    }
    

    function reset_0() {
        this.lives = this.startLives;
    }
    

    function add_1(lives) {
        if (!this.reachedLimit_0()) {
            if ((::jint(this.lives + lives) <= ::jint(this.getMaxlives_0()))) {
                this.lives = ::jshort((::jint(this.lives + lives)));
            } else {
                this.lives = this.getMaxlives_0();
            }
        }
    }
    

    function isAlive_0() {
        if ((::jint(this.lives) <= 0)) {
            return false;
        } else {
            return true;
        }
    }
    

    function getMaxlives_0() {
        return this.maxlives;
    }
    

    function reachedLimit_0() {
        if (((this.lives > this.maxlives) || (::jint(this.lives) < 0))) {
            return true;
        } else {
            return false;
        }
    }
    

    function deaths_1(lives) {
        if (!this.reachedLimit_0()) {
            if ((::jint(this.lives - lives) >= 0)) {
                this.lives = ::jshort((::jint(this.lives - lives)));
            } else {
                this.lives = 0;
            }
        }
    }
    

    function getStartLives_0() {
        return this.startLives;
    }
    

    function setStartLives_1(startLives) {
        this.startLives = startLives;
    }
}


