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
// package org.allbinary.media.image.comparison.motion

::AllMotionRectangles <- class(::MotionRectangles) {
    static jclassname = "AllMotionRectangles";
    static jpackage = "org.allbinary.media.image.comparison.motion";
    static jinterfaces = " ";

    function initFields_AllMotionRectangles() {
    }
    function staticGet_NAME() {
        if (!("AllMotionRectangles.NAME" in ::jstatic)) {
            ::jstatic["AllMotionRectangles.NAME"] <- null;
            ::jstatic["AllMotionRectangles.NAME"] <- "allMotionRectangles_";
        }
        return ::jstatic["AllMotionRectangles.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["AllMotionRectangles.NAME"] <- value;
        return value;
    };
    

    function jinit_AllMotionRectangles_1(imageComparisonResult) {
        ::MotionRectangles.jinit_MotionRectangles_2.call(this, ::AllMotionRectangles.staticGet_NAME(), imageComparisonResult);
        this.initFields_AllMotionRectangles();
        this.createMotionRectangles_1(imageComparisonResult);
        return this;
    }
    

    function createMotionRectangles_1(imageComparisonInfo) {
        local vector = imageComparisonInfo.getNonMatchingPixelVector_0();
        local size = vector.size_0();
        for (local index = 0; (index < size); index++) {
            local pixelDelta = vector.get_1(index);
            this.addPixelDeltaToAMotionRectangle_1(pixelDelta);
        }
    }
    

    function addPixelDeltaToExistingMotionRectangle_1(pixelDelta) {
        local vector = this.getVector_0();
        local size = vector.size_0();
        for (local index = 0; (index < size); index++) {
            local motionRectangle = vector.get_1(index);
            if (this.shouldPixelDeltaPartOfMotionRectangle_2(motionRectangle, pixelDelta)) {
                local newWidth = ::jint(pixelDelta.getPoint_0().getX_0() - motionRectangle.getRectangle_0().x);
                local newHeight = ::jint(pixelDelta.getPoint_0().getY_0() - motionRectangle.getRectangle_0().y);
                if ((newWidth < motionRectangle.getRectangle_0().width)) {
                    newWidth = motionRectangle.getRectangle_0().width;
                }
                if ((newHeight < motionRectangle.getRectangle_0().height)) {
                    newHeight = motionRectangle.getRectangle_0().height;
                }
                motionRectangle.getRectangle_0().setSize_2(newWidth, newHeight);
                return true;
            }
        }
        return false;
    }
    

    function addPixelDeltaToAMotionRectangle_1(pixelDelta) {
        if (!this.addPixelDeltaToExistingMotionRectangle_1(pixelDelta)) {
            local newRectangle = ::Rectangle().jinit_Rectangle_4(pixelDelta.getPoint_0().getX_0(), pixelDelta.getPoint_0().getY_0(), 1, 1);
            local motionRectangle = ::MotionRectangle().jinit_MotionRectangle_1(newRectangle);
            motionRectangle.getPixelDeltaVector_0().add_1(pixelDelta);
            this.getVector_0().add_1(motionRectangle);
        }
    }
    

    function shouldPixelDeltaPartOfMotionRectangle_2(motionRectangle, pixelDelta) {
        local isPixelLeftOfTheRectangle = false;
        if ((motionRectangle.getRectangle_0().y > pixelDelta.getPoint_0().getY_0())) {
            throw ::Exception().jinit_Exception_1("PixelAboveTheRectangle");
        }
        if ((motionRectangle.getRectangle_0().x > pixelDelta.getPoint_0().getX_0())) {
            isPixelLeftOfTheRectangle = true;
        }
        if (!isPixelLeftOfTheRectangle) {
            return this.isPixelDeltaLikelyPartOfMotionRectangle_2(motionRectangle, pixelDelta);
        }
        return false;
    }
    

    function isPixelDeltaLikelyPartOfMotionRectangle_2(motionRectangle, pixelDelta) {
        local maxX = ::jint(motionRectangle.getRectangle_0().x + motionRectangle.getRectangle_0().width);
        local maxY = ::jint(motionRectangle.getRectangle_0().y + motionRectangle.getRectangle_0().height);
        local horizontalDistance = ::jint(pixelDelta.getPoint_0().getX_0() - maxX);
        local verticalDistance = ::jint(pixelDelta.getPoint_0().getY_0() - maxY);
        if (((horizontalDistance < this.MAX_PIXEL_DISTANCE_THRESHOLD) && (verticalDistance < this.MAX_PIXEL_DISTANCE_THRESHOLD))) {
            return true;
        }
        return false;
    }
}


