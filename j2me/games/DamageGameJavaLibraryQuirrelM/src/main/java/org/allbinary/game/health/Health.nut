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
// package org.allbinary.game.health

::Health <- class(::JObject) {
    static jclassname = "Health";
    static jpackage = "org.allbinary.game.health";
    static jinterfaces = " HealthInterface ";
    static jclinitstate = [0, "Health"];
    health = 0;
    maxHealth = 0;
    healthListenerInterface = null;

    function initFields_Health() {
        ;
        ;
        this.healthListenerInterface = ::NullHealthListener.staticGet_NULL_HEALTH_LISTENER();
    }
    function staticGet_NULL_HEALTH() {
        if (::Health.jclinitstate[0] != 3) {
            ::jclinit(::Health);
            if (!("Health.NULL_HEALTH" in ::jstatic)) {
                ::jstatic["Health.NULL_HEALTH"] <- null;
                ::jstatic["Health.NULL_HEALTH"] <- ::Health().jinit_Health_1(0);
            }
        }
        return ::jstatic["Health.NULL_HEALTH"];
    }
    function staticSet_NULL_HEALTH(value) {
        if (::Health.jclinitstate[0] != 3) ::jclinit(::Health);
        ::jstatic["Health.NULL_HEALTH"] <- value;
        return value;
    };
    function staticGet_NAME() {
        if (!("Health.NAME" in ::jstatic)) ::jstatic["Health.NAME"] <- "Health Resource";
        return ::jstatic["Health.NAME"];
    }
    function staticSet_NAME(value) {
        if (::Health.jclinitstate[0] != 3) ::jclinit(::Health);
        ::jstatic["Health.NAME"] <- value;
        return value;
    };
    function staticGet_HEALTH_LABEL() {
        if (!("Health.HEALTH_LABEL" in ::jstatic)) ::jstatic["Health.HEALTH_LABEL"] <- "Health: ";
        return ::jstatic["Health.HEALTH_LABEL"];
    }
    function staticSet_HEALTH_LABEL(value) {
        if (::Health.jclinitstate[0] != 3) ::jclinit(::Health);
        ::jstatic["Health.HEALTH_LABEL"] <- value;
        return value;
    };
    function staticGet_MAX_HEALTH_LABEL() {
        if (!("Health.MAX_HEALTH_LABEL" in ::jstatic)) ::jstatic["Health.MAX_HEALTH_LABEL"] <- " Max: ";
        return ::jstatic["Health.MAX_HEALTH_LABEL"];
    }
    function staticSet_MAX_HEALTH_LABEL(value) {
        if (::Health.jclinitstate[0] != 3) ::jclinit(::Health);
        ::jstatic["Health.MAX_HEALTH_LABEL"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::Health, ["NULL_HEALTH", "NAME", "HEALTH_LABEL", "MAX_HEALTH_LABEL"]);
    }
    

    function jinit_Health_1(maxHealth) {
        if (::Health.jclinitstate[0] != 3) ::jclinit(::Health);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Health();
        this.setMaxHealth_1(maxHealth);
        this.setHealth_1(maxHealth);
        return this;
    }
    

    function heal_1(ahealth) {
        local newHealth = ::jint(this.getHealth_0() + ahealth);
        if ((newHealth > this.getMaxHealth_0())) {
            this.setHealth_1(this.getMaxHealth_0());
        } else {
            this.setHealth_1(newHealth);
        }
    }
    

    function healMax_0() {
        this.setHealth_1(this.getMaxHealth_0());
    }
    

    function isDamaged_0() {
        if ((this.getHealth_0() != this.getMaxHealth_0())) {
            return true;
        } else {
            return false;
        }
    }
    

    function damage_1(ahealth) {
        if ((ahealth < 0)) {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1("******* Trying to heal when damaging. Damage: ");
            stringBuffer.appendint_1(ahealth);
            stringBuffer.append_1(::CommonSeps.getInstance_0().SPACE);
            stringBuffer.append_1(this.toString_0());
            ::ForcedLogUtil.log_2(::jcall(stringBuffer, "toString_0"), this);
            return;
        }
        local health = ::jint(this.getHealth_0() - ahealth);
        this.setHealth_1(health);
    }
    

    function isAlive_0() {
        if ((this.getHealth_0() <= 0)) {
            return false;
        } else {
            return true;
        }
    }
    

    function getMaxHealth_0() {
        return this.maxHealth;
    }
    

    function setMaxHealth_1(maxHealth) {
        this.maxHealth = maxHealth;
    }
    

    function setHealth_1(health) {
        if ((health > this.getMaxHealth_0())) {
            this.health = this.getMaxHealth_0();
        } else if ((health < 0)) {
            this.health = 0;
        } else {
            this.health = health;
        }
        if ((this.healthListenerInterface != null)) {
            this.healthListenerInterface.onHealthChange_0();
        }
    }
    

    function getHealth_0() {
        return this.health;
    }
    

    function addListener_1(healthGraphic) {
        this.healthListenerInterface = healthGraphic;
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::Health.staticGet_HEALTH_LABEL());
        stringBuffer.appendint_1(this.health);
        stringBuffer.append_1(::Health.staticGet_MAX_HEALTH_LABEL());
        stringBuffer.appendint_1(this.maxHealth);
        return ::jcall(stringBuffer, "toString_0");
    }
}


