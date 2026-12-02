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
// package org.allbinary.input.automation.module.game.skill

::GameSkillType <- class(::JObject) {
    static jclassname = "GameSkillType";
    static jpackage = "org.allbinary.input.automation.module.game.skill";
    static jinterfaces = " ";
    SPELL_GAME_SKILL_TYPE = null;
    name = null;

    function initFields_GameSkillType() {
        this.SPELL_GAME_SKILL_TYPE = "SpellGameSkillType: ";
        this.name = null;
    }
    function staticGet_MANA() {
        if (!("GameSkillType.MANA" in ::jstatic)) {
            ::jstatic["GameSkillType.MANA"] <- null;
            ::jstatic["GameSkillType.MANA"] <- ::GameSkillType().jinit_GameSkillType_1("Mana");
        }
        return ::jstatic["GameSkillType.MANA"];
    }
    function staticSet_MANA(value) {
        ::jstatic["GameSkillType.MANA"] <- value;
        return value;
    };
    function staticGet_REPLENISH() {
        if (!("GameSkillType.REPLENISH" in ::jstatic)) {
            ::jstatic["GameSkillType.REPLENISH"] <- null;
            ::jstatic["GameSkillType.REPLENISH"] <- ::GameSkillType().jinit_GameSkillType_1("Replenish");
        }
        return ::jstatic["GameSkillType.REPLENISH"];
    }
    function staticSet_REPLENISH(value) {
        ::jstatic["GameSkillType.REPLENISH"] <- value;
        return value;
    };
    function staticGet_TIMED() {
        if (!("GameSkillType.TIMED" in ::jstatic)) {
            ::jstatic["GameSkillType.TIMED"] <- null;
            ::jstatic["GameSkillType.TIMED"] <- ::GameSkillType().jinit_GameSkillType_1("Timed");
        }
        return ::jstatic["GameSkillType.TIMED"];
    }
    function staticSet_TIMED(value) {
        ::jstatic["GameSkillType.TIMED"] <- value;
        return value;
    };
    function staticGet_ATTACK() {
        if (!("GameSkillType.ATTACK" in ::jstatic)) {
            ::jstatic["GameSkillType.ATTACK"] <- null;
            ::jstatic["GameSkillType.ATTACK"] <- ::GameSkillType().jinit_GameSkillType_1("Attack");
        }
        return ::jstatic["GameSkillType.ATTACK"];
    }
    function staticSet_ATTACK(value) {
        ::jstatic["GameSkillType.ATTACK"] <- value;
        return value;
    };
    function staticGet_TRANSPORT() {
        if (!("GameSkillType.TRANSPORT" in ::jstatic)) {
            ::jstatic["GameSkillType.TRANSPORT"] <- null;
            ::jstatic["GameSkillType.TRANSPORT"] <- ::GameSkillType().jinit_GameSkillType_1("Transport");
        }
        return ::jstatic["GameSkillType.TRANSPORT"];
    }
    function staticSet_TRANSPORT(value) {
        ::jstatic["GameSkillType.TRANSPORT"] <- value;
        return value;
    };
    

    function jinit_GameSkillType_1(name) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GameSkillType();
        this.setName_1(name);
        return this;
    }
    

    function getName_0() {
        return this.name;
    }
    

    function setName_1(name) {
        this.name = name;
    }
    

    function toString_0() {
        return (this.SPELL_GAME_SKILL_TYPE + this.getName_0());
    }
}


