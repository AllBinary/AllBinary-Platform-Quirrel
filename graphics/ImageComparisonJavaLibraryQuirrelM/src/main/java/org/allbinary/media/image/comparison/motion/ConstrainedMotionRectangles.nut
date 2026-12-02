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

::ConstrainedMotionRectangles <- class(::MotionRectangles) {
    static jclassname = "ConstrainedMotionRectangles";
    static jpackage = "org.allbinary.media.image.comparison.motion";
    static jinterfaces = " ";
    logUtil = null;
    motionRectangleConstraintsInterface = null;

    function initFields_ConstrainedMotionRectangles() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.motionRectangleConstraintsInterface = null;
    }
    function staticGet_NAME() {
        if (!("ConstrainedMotionRectangles.NAME" in ::jstatic)) {
            ::jstatic["ConstrainedMotionRectangles.NAME"] <- null;
            ::jstatic["ConstrainedMotionRectangles.NAME"] <- "constrainedMotionRectangles_";
        }
        return ::jstatic["ConstrainedMotionRectangles.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["ConstrainedMotionRectangles.NAME"] <- value;
        return value;
    };
    

    function jinit_ConstrainedMotionRectangles_2(motionRectangleConstraintsInterface, motionRectangles) {
        ::MotionRectangles.jinit_MotionRectangles_2.call(this, ::ConstrainedMotionRectangles.staticGet_NAME(), motionRectangles.getImageComparisonResult_0());
        this.initFields_ConstrainedMotionRectangles();
        this.setMotionRectangleConstraintsInterface_1(motionRectangleConstraintsInterface);
        return this;
    }
    

    function applyMotionRectangleConstraints_1(motionRectangles) {
        this.logUtil.putF_3(("Start - Size Before: " + ::jstr(motionRectangles.getVector_0().size_0())), this, "applyMotionRectangleConstraints");
        local bufferedImageArray = motionRectangles.getImageComparisonResult_0().getBufferedImages_0();
        local bufferedImage = bufferedImageArray[1];
        local vector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local vector2 = motionRectangles.getVector_0();
        local size = vector2.size_0();
        for (local index = 0; (index < size); index++) {
            local motionRectangle = vector2.get_1(index);
            local rectangle = motionRectangle.getRectangle_0();
            local isTooSmall = this.getMotionRectangleConstraintsInterface_0().isTooSmall_1(rectangle);
            if (isTooSmall) {
                continue;
            }
            local isAreaTooSmall = this.getMotionRectangleConstraintsInterface_0().isAreaTooSmall_1(rectangle);
            if (isAreaTooSmall) {
                continue;
            }
            local isTooBig = this.getMotionRectangleConstraintsInterface_0().isTooBig_1(rectangle);
            if (isTooBig) {
                continue;
            }
            local isValid = this.getMotionRectangleConstraintsInterface_0().isValid_3(this.getImageComparisonResult_0().getFrameTwo_0(), bufferedImage, motionRectangle.getRectangle_0());
            if (!isValid) {
                continue;
            }
            if ((((!isTooSmall && !isAreaTooSmall) && !isTooBig) && isValid)) {
                vector.add_1(motionRectangle);
            }
        }
        this.setVector_1(vector);
    }
    

    function getMotionRectangleConstraintsInterface_0() {
        return this.motionRectangleConstraintsInterface;
    }
    

    function setMotionRectangleConstraintsInterface_1(motionRectangleConstraintsInterface) {
        this.motionRectangleConstraintsInterface = motionRectangleConstraintsInterface;
    }
}


