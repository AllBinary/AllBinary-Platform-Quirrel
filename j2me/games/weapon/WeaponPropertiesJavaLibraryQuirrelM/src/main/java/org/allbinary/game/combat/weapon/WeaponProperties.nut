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
// package org.allbinary.game.combat.weapon

::WeaponProperties <- class(::SimpleWeaponProperties) {
    static jclassname = "WeaponProperties";
    static jpackage = "org.allbinary.game.combat.weapon";
    static jinterfaces = " ";
    static jclinitstate = [0, "WeaponProperties"];
    reloadTime = 0;
    targetingTime = 0;
    speed = null;
    MAX = 0;
    ZERO = 0;

    function initFields_WeaponProperties() {
        ;
        ;
        this.speed = ::BasicDecimal.staticGet_ZERO_BIGDECIMAL();
        this.MAX = 10240;
        this.ZERO = 0;
    }
    function staticGet_NULL_WEAPON_PROPERTIES() {
        if (::WeaponProperties.jclinitstate[0] != 3) {
            ::jclinit(::WeaponProperties);
            if (!("WeaponProperties.NULL_WEAPON_PROPERTIES" in ::jstatic)) {
                ::jstatic["WeaponProperties.NULL_WEAPON_PROPERTIES"] <- null;
                ::jstatic["WeaponProperties.NULL_WEAPON_PROPERTIES"] <- ::WeaponProperties().jinit_WeaponProperties_5(0, 0, 0, 0, ::jshort(0));
            }
        }
        return ::jstatic["WeaponProperties.NULL_WEAPON_PROPERTIES"];
    }
    function staticSet_NULL_WEAPON_PROPERTIES(value) {
        if (::WeaponProperties.jclinitstate[0] != 3) ::jclinit(::WeaponProperties);
        ::jstatic["WeaponProperties.NULL_WEAPON_PROPERTIES"] <- value;
        return value;
    };
    function staticGet_messageSent() {
        if (::WeaponProperties.jclinitstate[0] != 3) {
            ::jclinit(::WeaponProperties);
            if (!("WeaponProperties.messageSent" in ::jstatic)) {
                ::jstatic["WeaponProperties.messageSent"] <- false;
                ::jstatic["WeaponProperties.messageSent"] <- false;
            }
        }
        return ::jstatic["WeaponProperties.messageSent"];
    }
    function staticSet_messageSent(value) {
        if (::WeaponProperties.jclinitstate[0] != 3) ::jclinit(::WeaponProperties);
        ::jstatic["WeaponProperties.messageSent"] <- value;
        return value;
    };
    function staticGet_DAMAGE() {
        if (!("WeaponProperties.DAMAGE" in ::jstatic)) ::jstatic["WeaponProperties.DAMAGE"] <- "Damage: ";
        return ::jstatic["WeaponProperties.DAMAGE"];
    }
    function staticSet_DAMAGE(value) {
        if (::WeaponProperties.jclinitstate[0] != 3) ::jclinit(::WeaponProperties);
        ::jstatic["WeaponProperties.DAMAGE"] <- value;
        return value;
    };
    function staticGet_RANGE() {
        if (!("WeaponProperties.RANGE" in ::jstatic)) ::jstatic["WeaponProperties.RANGE"] <- "Range: ";
        return ::jstatic["WeaponProperties.RANGE"];
    }
    function staticSet_RANGE(value) {
        if (::WeaponProperties.jclinitstate[0] != 3) ::jclinit(::WeaponProperties);
        ::jstatic["WeaponProperties.RANGE"] <- value;
        return value;
    };
    function staticGet_RELOAD() {
        if (!("WeaponProperties.RELOAD" in ::jstatic)) ::jstatic["WeaponProperties.RELOAD"] <- "Reload: ";
        return ::jstatic["WeaponProperties.RELOAD"];
    }
    function staticSet_RELOAD(value) {
        if (::WeaponProperties.jclinitstate[0] != 3) ::jclinit(::WeaponProperties);
        ::jstatic["WeaponProperties.RELOAD"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::WeaponProperties, ["NULL_WEAPON_PROPERTIES", "messageSent", "DAMAGE", "RANGE", "RELOAD"]);
    }
    

    function jinit_WeaponProperties_5(reloadTime, targetingTime, speed, damage, dissipation) {
        if (::WeaponProperties.jclinitstate[0] != 3) ::jclinit(::WeaponProperties);
        ::SimpleWeaponProperties.jinit_SimpleWeaponProperties_0.call(this);
        this.initFields_WeaponProperties();
        if ((((speed < this.MAX) && (speed != 0)) && !::WeaponProperties.staticGet_messageSent())) {
            local MESSAGE = "Danger Danger Danger: Speed probably to slow if using 1 degree calculations as velocity for a single axis could be below 1024: ";
            local commonStrings = ::CommonStrings.getInstance_0();
            ::PreLogUtil.put_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(MESSAGE).appendlong_1(speed), "toString_0"), this, commonStrings.CONSTRUCTOR);
            ::WeaponProperties.staticSet_messageSent(true);
        }
        this.setReloadTime_1(reloadTime);
        this.setTargetingTime_1(targetingTime);
        this.setDamage_1(damage);
        this.setDissipation_1(dissipation);
        this.setSpeed_1(::BasicDecimal().jinit_BasicDecimal_1(speed));
        if ((dissipation != this.ZERO)) {
            local unscaledDamage = (this.speed.getUnscaled_0() * damage);
            local scaledDissipation = ::jint(::jint(dissipation) * this.speed.getScaledFactorValue_0());
            local value = (::jldiv(unscaledDamage, scaledDissipation));
            this.setRange_1((::jint(((value * 9))) / 10));
        }
        return this;
    }
    

    function setReloadTime_1(reloadTime) {
        this.reloadTime = reloadTime;
    }
    

    function getReloadTime_0() {
        return this.reloadTime;
    }
    

    function setTargetingTime_1(targetingTime) {
        this.targetingTime = targetingTime;
    }
    

    function getTargetingTime_0() {
        return this.targetingTime;
    }
    

    function getSpeed_0() {
        return this.speed;
    }
    

    function setSpeed_1(speed) {
        this.speed = speed;
    }
    

    function getDamageI_1(range) {
        return ::jint(this.getDamage_0() - (::jint((::jint(::jint(this.getDissipation_0()) * range)) / this.speed.getScaled_0())));
    }
    

    function toStringArray_0() {
        local index = 0;
        local stringArray = ::jnewarray(3, null);
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        { let jix1 = index++; stringArray[jix1] = ::jcall(stringBuffer.append_1(::WeaponProperties.staticGet_DAMAGE()).appendint_1(this.getDamage_0()), "toString_0") };
        stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
        { let jix1 = index++; stringArray[jix1] = ::jcall(stringBuffer.append_1(::WeaponProperties.staticGet_RANGE()).appendint_1(this.getRange_0()), "toString_0") };
        stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
        { let jix1 = index++; stringArray[jix1] = ::jcall(stringBuffer.append_1(::WeaponProperties.staticGet_RELOAD()).appendlong_1(this.getReloadTime_0()), "toString_0") };
        return stringArray;
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::WeaponProperties.staticGet_DAMAGE()).appendint_1(this.getDamage_0());
        stringBuffer.append_1(::CommonSeps.getInstance_0().SPACE);
        stringBuffer.append_1(::WeaponProperties.staticGet_RANGE()).appendint_1(this.getRange_0());
        stringBuffer.append_1(::CommonSeps.getInstance_0().SPACE);
        stringBuffer.append_1(::WeaponProperties.staticGet_RELOAD()).appendlong_1(this.getReloadTime_0());
        return ::jcall(stringBuffer, "toString_0");
    }
}


