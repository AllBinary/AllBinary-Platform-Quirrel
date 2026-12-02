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
// package org.allbinary.input.automation.module.game

::HitPointGameObject <- class(::MeteredGameObject) {
    static jclassname = "HitPointGameObject";
    static jpackage = "org.allbinary.input.automation.module.game";
    static jinterfaces = " HitPointGameObjectInterface ";
    damaged = false;
    closeDeath = false;
    HP_LABEL = null;
    IS_DAMAGED_LABEL = null;
    IS_CLOSE_DEATH_LABEL = null;

    function initFields_HitPointGameObject() {
        this.damaged = false;
        this.closeDeath = false;
        this.HP_LABEL = "HP: ";
        this.IS_DAMAGED_LABEL = "isDamaged: ";
        this.IS_CLOSE_DEATH_LABEL = "isCloseDeath: ";
    }
    

    function jinit_HitPointGameObject_4(bufferedImage, minX, maxX, y) {
        ::MeteredGameObject.jinit_MeteredGameObject_4.call(this, bufferedImage, minX, maxX, y);
        this.initFields_HitPointGameObject();
        if ((::jcall(this.getRatios_0()[::jint(bufferedImage.len() - 1)], "doubleValue_0") < ::jtofloat(1.0))) {
            this.setDamaged_1(true);
        } else {
            this.setDamaged_1(false);
        }
        if ((::jcall(this.getRatios_0()[::jint(bufferedImage.len() - 1)], "doubleValue_0") > ::jtofloat(0.25))) {
            this.closeDeath = false;
        } else {
            this.closeDeath = true;
        }
        return this;
    }
    

    function isMoreThan_1(aFloat) {
        if ((::jcall(this.getRatios_0()[::jint(this.getRatios_0().len() - 1)], "doubleValue_0") > aFloat)) {
            return true;
        } else {
            return false;
        }
    }
    

    function isCloseDeath_0() {
        return this.closeDeath;
    }
    

    function setCloseDeath_1(closeDeath) {
        this.closeDeath = closeDeath;
    }
    

    function isDamaged_0() {
        return this.damaged;
    }
    

    function setDamaged_1(damaged) {
        this.damaged = damaged;
    }
    

    function toString_0() {
        local commonSeps = ::CommonSeps.getInstance_0();
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(this.HP_LABEL);
        stringBuffer.append_1(::MeteredGameObject.toString_0.call(this));
        stringBuffer.append_1(commonSeps.NEW_LINE);
        stringBuffer.append_1(this.IS_DAMAGED_LABEL);
        stringBuffer.appendboolean_1(this.isDamaged_0());
        stringBuffer.append_1(commonSeps.NEW_LINE);
        stringBuffer.append_1(this.IS_CLOSE_DEATH_LABEL);
        stringBuffer.appendboolean_1(this.isCloseDeath_0());
        return ::jcall(stringBuffer, "toString_0");
    }
}


