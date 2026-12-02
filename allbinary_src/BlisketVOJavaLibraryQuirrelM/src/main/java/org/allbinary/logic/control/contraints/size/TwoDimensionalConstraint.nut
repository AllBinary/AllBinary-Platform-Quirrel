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
// package org.allbinary.logic.control.contraints.size

::TwoDimensionalConstraint <- class(::JObject) {
    static jclassname = "TwoDimensionalConstraint";
    static jpackage = "org.allbinary.logic.control.contraints.size";
    static jinterfaces = " TwoDimensionalConstraintInterface ";
    widthSizeConstraintInterface = null;
    heightSizeConstraintInterface = null;

    function initFields_TwoDimensionalConstraint() {
        this.widthSizeConstraintInterface = null;
        this.heightSizeConstraintInterface = null;
    }
    

    function jinit_TwoDimensionalConstraint_1(node) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TwoDimensionalConstraint();
        return this;
    }
    

    function getHeight_0() {
        return this.heightSizeConstraintInterface;
    }
    

    function getWidth_0() {
        return this.widthSizeConstraintInterface;
    }
    

    function setHeight_1(heightSizeConstraintInterface) {
        this.heightSizeConstraintInterface = heightSizeConstraintInterface;
    }
    

    function setWidth_1(widthSizeConstraintInterface) {
        this.widthSizeConstraintInterface = widthSizeConstraintInterface;
    }
}


