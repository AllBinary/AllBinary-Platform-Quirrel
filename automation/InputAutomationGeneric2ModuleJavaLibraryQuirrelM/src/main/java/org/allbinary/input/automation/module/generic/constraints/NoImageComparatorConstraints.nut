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

::NoImageComparatorConstraints <- class(::ImageComparatorConstraints) {
    static jclassname = "NoImageComparatorConstraints";
    static jpackage = "org.allbinary.input.automation.module.generic.constraints";
    static jinterfaces = " ";

    function initFields_NoImageComparatorConstraints() {
    }
    

    function jinit_NoImageComparatorConstraints_0() {
        ::ImageComparatorConstraints.jinit_ImageComparatorConstraints_1.call(this, 1);
        this.initFields_NoImageComparatorConstraints();
        this.setMaxNonMatchingPixelDeltas_1(::Integer.staticGet_MAX_VALUE());
        return this;
    }
    

    function isColorAllowed_3(frame, point, color) {
        return true;
    }
    

    function isImageValid_1(bufferedImage) {
        return true;
    }
}


