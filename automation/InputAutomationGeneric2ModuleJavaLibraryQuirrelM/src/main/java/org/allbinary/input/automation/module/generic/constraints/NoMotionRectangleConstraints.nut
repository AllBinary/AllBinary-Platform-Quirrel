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
// package org.allbinary.input.automation.module.generic.constraints

::NoMotionRectangleConstraints <- class(::MotionRectangleConstraints) {
    static jclassname = "NoMotionRectangleConstraints";
    static jpackage = "org.allbinary.input.automation.module.generic.constraints";
    static jinterfaces = " ";

    function initFields_NoMotionRectangleConstraints() {
    }
    

    function jinit_NoMotionRectangleConstraints_0() {
        ::MotionRectangleConstraints.jinit_MotionRectangleConstraints_0.call(this);
        this.initFields_NoMotionRectangleConstraints();
        this.setMinDimension_1(::Dimension().jinit_Dimension_2(0, 0));
        this.setMinArea_1(0);
        this.setMaxDimension_1(::Dimension().jinit_Dimension_2(::Integer.staticGet_MAX_VALUE(), ::Integer.staticGet_MAX_VALUE()));
        this.setMaxMotionRectangles_1(::Integer.staticGet_MAX_VALUE());
        return this;
    }
    

    function isValid_3(frame, bufferedImage, rectangle) {
        return true;
    }
}


