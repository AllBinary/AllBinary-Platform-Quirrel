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
// package org.allbinary.input.automation.module

::ImageComparatorConstraints <- class(::JObject) {
    static jclassname = "ImageComparatorConstraints";
    static jpackage = "org.allbinary.input.automation.module";
    static jinterfaces = " ImageComparatorConstraintsInterface ";
    logUtil = null;
    avoidVector = null;
    maxNonMatchingPixelDeltas = 0;
    doImageComparisonEveryNthFrame = 0;

    function initFields_ImageComparatorConstraints() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.avoidVector = null;
        this.maxNonMatchingPixelDeltas = 0;
        ;
    }
    

    function jinit_ImageComparatorConstraints_1(doImageComparisonEveryNthFrame) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ImageComparatorConstraints();
        this.doImageComparisonEveryNthFrame = doImageComparisonEveryNthFrame;
        this.setAvoidVector_1(::BasicArrayListD().jinit_BasicArrayListD_0());
        return this;
    }
    

    function getAvoidVector_0() {
        return this.avoidVector;
    }
    

    function isColorAllowed_3(frame, point, color) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    // jquirrel overload: Rectangle
    function isCollisionWithAvoidRectangles_1_jo1(rectangle) {
        local isCollsionWithAvoidRectangles = false;
        local avoidVector = this.getAvoidVector_0();
        local size = avoidVector.size_0();
        for (local index = 0; (index < size); index++) {
            local avoidRectangle = avoidVector.get_1(index);
            if (::RectangleCollisionUtil.isCollision_2(avoidRectangle, rectangle)) {
                isCollsionWithAvoidRectangles = true;
            }
        }
        return isCollsionWithAvoidRectangles;
    }
    

    // jquirrel overload: GPoint
    function isCollisionWithAvoidRectangles_1_jo2(point) {
        local isCollsionWithAvoidRectangles = false;
        local avoidVector = this.getAvoidVector_0();
        local size = avoidVector.size_0();
        for (local index = 0; (index < size); index++) {
            local avoidRectangle = avoidVector.get_1(index);
            if (::RectangleCollisionUtil.isCollision_2(avoidRectangle, point)) {
                isCollsionWithAvoidRectangles = true;
                break;
            }
        }
        return isCollsionWithAvoidRectangles;
    }

    // Quirrel: Java overloads of isCollisionWithAvoidRectangles_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function isCollisionWithAvoidRectangles_1(jarg0) {
        if (::jquirreloverload([jarg0], "Rectangle")) return this.isCollisionWithAvoidRectangles_1_jo1(jarg0);
        return this.isCollisionWithAvoidRectangles_1_jo2(jarg0);
    }
    

    function setAvoidVector_1(avoidVector) {
        this.avoidVector = avoidVector;
    }
    

    function getMaxNonMatchingPixelDeltas_0() {
        return this.maxNonMatchingPixelDeltas;
    }
    

    function setMaxNonMatchingPixelDeltas_1(maxNonMatchingPixelDeltas) {
        this.maxNonMatchingPixelDeltas = maxNonMatchingPixelDeltas;
    }
    

    function isFrameAllowed_1(frame) {
        local remainder = (((::jint(frame + 1)) % this.doImageComparisonEveryNthFrame));
        this.logUtil.putF_3((((((" Frame: " + ::jstr(frame)) + " remainder: ") + ::jstr(remainder)) + " this.doImageComparisonEveryNthFrame: ") + ::jstr(this.doImageComparisonEveryNthFrame)), this, "isCollisionWithAvoidRectangles");
        if ((remainder == 0)) {
            return true;
        } else {
            return false;
        }
    }
    

    function isImageValid_1(bufferedImage) {
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function log_0() {
        local avoidVector = this.getAvoidVector_0();
        local size = avoidVector.size_0();
        for (local index = 0; (index < size); index++) {
            local avoidRectangle = avoidVector.get_1(index);
            this.logUtil.putF_3(("Avoid Rectangle: " + ::jstr(avoidRectangle)), this, "log");
        }
    }
}


