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
// package org.allbinary.game.combat.damage

::DamageUtil <- class(::JObject) {
    static jclassname = "DamageUtil";
    static jpackage = "org.allbinary.game.combat.damage";
    static jinterfaces = " ";
    static jclinitstate = [0, "DamageUtil"];
    logUtil = null;
    COLLIDE = null;

    function initFields_DamageUtil() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.COLLIDE = "collide";
    }
    function staticGet_instance() {
        if (::DamageUtil.jclinitstate[0] != 3) {
            ::jclinit(::DamageUtil);
            if (!("DamageUtil.instance" in ::jstatic)) {
                ::jstatic["DamageUtil.instance"] <- null;
                ::jstatic["DamageUtil.instance"] <- ::DamageUtil().jinit_DamageUtil_0();
            }
        }
        return ::jstatic["DamageUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::DamageUtil.jclinitstate[0] != 3) ::jclinit(::DamageUtil);
        ::jstatic["DamageUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::DamageUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::DamageUtil.staticGet_instance();
    }
    

    function jinit_DamageUtil_0() {
        if (::DamageUtil.jclinitstate[0] != 3) ::jclinit(::DamageUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_DamageUtil();
        return this;
    }
    

    function process_2(damageableInterface, damageableInterface2) {
        damageableInterface.damage_2(damageableInterface2.getDamage_1(0), 0);
    }
    

    function debugDamage_2(collidableInterfaceCompositeInterface1, collidableInterfaceCompositeInterface) {
        local collidableDestroyableDamageableLayer = collidableInterfaceCompositeInterface;
        local damage = collidableDestroyableDamageableLayer.getDamage_1(0);
        if ((damage > 20000)) {
            local stringBuffer = ::StringMaker().jinit_StringMaker_0();
            stringBuffer.append_1("Collision ");
            stringBuffer.append_1(::jcall(collidableInterfaceCompositeInterface1, "toString_0"));
            stringBuffer.append_1(" with: ");
            stringBuffer.append_1(::jcall(collidableInterfaceCompositeInterface, "toString_0"));
            stringBuffer.append_1(" damage: ");
            stringBuffer.appendint_1(damage);
            this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), collidableInterfaceCompositeInterface1, this.COLLIDE);
        }
    }
}


