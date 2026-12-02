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

::MeteredGameObject <- class(::JObject) {
    static jclassname = "MeteredGameObject";
    static jpackage = "org.allbinary.input.automation.module.game";
    static jinterfaces = " MeteredGameObjectInterface ";
    ratios = null;
    good = false;
    dropping = false;
    minX = null;
    maxX = null;
    y = null;
    size = null;
    RATIOS_LABEL = null;
    IS_GOOD_LABEL = null;
    IS_DROPPPING_LABEL = null;

    function initFields_MeteredGameObject() {
        this.ratios = null;
        this.good = false;
        this.dropping = false;
        this.minX = null;
        this.maxX = null;
        this.y = null;
        this.size = null;
        this.RATIOS_LABEL = "Ratios: ";
        this.IS_GOOD_LABEL = "isGood: ";
        this.IS_DROPPPING_LABEL = "isDropping: ";
    }
    

    function jinit_MeteredGameObject_4(bufferedImage, minX, maxX, y) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_MeteredGameObject();
        this.setRatios_1(::jnewarray(bufferedImage.len(), null));
        this.setMinX_1(minX);
        this.setMaxX_1(maxX);
        this.setY_1(y);
        this.setSize_1((maxX - minX));
        for (local index = 0; (index < bufferedImage.len()); index++) {
            local nominator = ::GraphicsAnalysisUtil.getNominator_4(bufferedImage[index], this.getMinX_0(), this.getMaxX_0(), this.getY_0());
            this.getRatios_0()[index] = (nominator / this.getSize_0());
        }
        if ((::jcall(this.getRatios_0()[::jint(bufferedImage.len() - 1)], "doubleValue_0") > ::jtofloat(0.93))) {
            this.setGood_1(true);
        } else {
            this.setGood_1(false);
        }
        if ((::jcall(this.getRatios_0()[::jint(bufferedImage.len() - 1)], "doubleValue_0") < ::jcall(this.getRatios_0()[0], "doubleValue_0"))) {
            this.setDropping_1(true);
        } else {
            this.setDropping_1(false);
        }
        return this;
    }
    

    function isGood_0() {
        return this.good;
    }
    

    function setGood_1(good) {
        this.good = good;
    }
    

    function isDropping_0() {
        return this.dropping;
    }
    

    function setDropping_1(dropping) {
        this.dropping = dropping;
    }
    

    function getRatios_0() {
        return this.ratios;
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        local commonSeps = ::CommonSeps.getInstance_0();
        stringBuffer.append_1(commonSeps.NEW_LINE);
        stringBuffer.append_1(this.RATIOS_LABEL);
        for (local index = 0; (index < this.getRatios_0().len()); index++) {
            stringBuffer.append_1(::jcall(this.getRatios_0()[index], "toString_0"));
            if ((index < ::jint(this.getRatios_0().len() - 1))) {
                stringBuffer.append_1(commonSeps.COMMA_SEP);
            }
        }
        stringBuffer.append_1(commonSeps.NEW_LINE);
        stringBuffer.append_1(this.IS_GOOD_LABEL);
        stringBuffer.appendboolean_1(this.isGood_0());
        stringBuffer.append_1(commonSeps.NEW_LINE);
        stringBuffer.append_1(this.IS_DROPPPING_LABEL);
        stringBuffer.appendboolean_1(this.isDropping_0());
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function setRatios_1(ratios) {
        this.ratios = ratios;
    }
    

    function getMinX_0() {
        return this.minX;
    }
    

    function setMinX_1(minX) {
        this.minX = minX;
    }
    

    function getMaxX_0() {
        return this.maxX;
    }
    

    function setMaxX_1(maxX) {
        this.maxX = maxX;
    }
    

    function getY_0() {
        return this.y;
    }
    

    function setY_1(y) {
        this.y = y;
    }
    

    function getSize_0() {
        return this.size;
    }
    

    function setSize_1(size) {
        this.size = size;
    }
}


