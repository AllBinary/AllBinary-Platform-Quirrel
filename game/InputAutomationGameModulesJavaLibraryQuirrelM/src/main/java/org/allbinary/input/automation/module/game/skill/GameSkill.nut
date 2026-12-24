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

::GameSkill <- class(::JObject) {
    static jclassname = "GameSkill";
    static jpackage = "org.allbinary.input.automation.module.game.skill";
    static jinterfaces = " ";
    static jclinitstate = [0, "GameSkill"];
    gameSkillType = null;
    extra = null;
    time = 0;
    vector = null;
    GAME_SKILL_LABEL = null;
    EXTRA_LABEL = null;
    TIME_LABEL = null;

    function initFields_GameSkill() {
        ;
        ;
        ;
        ;
        this.GAME_SKILL_LABEL = "GameSkill: ";
        this.EXTRA_LABEL = "Extra: ";
        this.TIME_LABEL = "Time: ";
    }
    function staticGet_hashMap() {
        if (::GameSkill.jclinitstate[0] != 3) {
            ::jclinit(::GameSkill);
            if (!("GameSkill.hashMap" in ::jstatic)) {
                ::jstatic["GameSkill.hashMap"] <- null;
                ::jstatic["GameSkill.hashMap"] <- ::StdUtil.getInstance_0().createHashMap_0();
            }
        }
        return ::jstatic["GameSkill.hashMap"];
    }
    function staticSet_hashMap(value) {
        if (::GameSkill.jclinitstate[0] != 3) ::jclinit(::GameSkill);
        ::jstatic["GameSkill.hashMap"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GameSkill, ["hashMap"]);
    }
    

    function jinit_GameSkill_3(gameSkillType, extra, time) {
        if (::GameSkill.jclinitstate[0] != 3) ::jclinit(::GameSkill);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GameSkill();
        this.setGameSkillType_1(gameSkillType);
        this.setExtra_1(extra);
        this.setTime_1(time);
        this.vector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        ::GameSkill.staticGet_hashMap().put_2(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::jcall(this.getGameSkillType_0(), "getName_0")).append_1(::CommonSeps.getInstance_0().SPACE).append_1(extra), "toString_0"), this);
        return this;
    }
    

    function getGameSkillType_0() {
        return this.gameSkillType;
    }
    

    function setGameSkillType_1(gameSkillType) {
        this.gameSkillType = gameSkillType;
    }
    

    function getExtra_0() {
        return this.extra;
    }
    

    function setExtra_1(extra) {
        this.extra = extra;
    }
    

    function getTime_0() {
        return this.time;
    }
    

    function setTime_1(time) {
        this.time = time;
    }
    

    function addProperty_1(gameSkillPropertyInterface) {
        this.vector.add_1(gameSkillPropertyInterface);
    }
    

    function getProperties_0() {
        return this.vector;
    }
    

    function getInstance_2(gameSkillType, extra) {
        if (::GameSkill.jclinitstate[0] != 3) ::jclinit(::GameSkill);
        return ::GameSkill.staticGet_hashMap().get_1(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::jcall(gameSkillType, "getName_0")).append_1(::CommonSeps.getInstance_0().SPACE).append_1(extra), "toString_0"));
    }
    

    function toString_0() {
        local commonSeps = ::CommonSeps.getInstance_0();
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(this.GAME_SKILL_LABEL);
        stringBuffer.append_1(::jcall(this.getGameSkillType_0(), "toString_0"));
        stringBuffer.append_1(commonSeps.SPACE);
        stringBuffer.append_1(this.EXTRA_LABEL);
        stringBuffer.append_1(this.getExtra_0());
        stringBuffer.append_1(commonSeps.SPACE);
        stringBuffer.append_1(this.TIME_LABEL);
        stringBuffer.appendlong_1(this.getTime_0());
        return ::jcall(stringBuffer, "toString_0");
    }
}


