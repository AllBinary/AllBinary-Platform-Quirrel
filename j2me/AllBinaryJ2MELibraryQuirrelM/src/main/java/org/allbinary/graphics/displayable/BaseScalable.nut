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
// package org.allbinary.graphics.displayable

::BaseScalable <- class(::JObject) {
    static jclassname = "BaseScalable";
    static jpackage = "org.allbinary.graphics.displayable";
    static jinterfaces = " ScalableListener ";

    function initFields_BaseScalable() {
    }

    function jinit_BaseScalable_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BaseScalable();
        return this;
    }
    

    function getRatio_1(ratio) {
        return 1.0;
    }
    

    function getLeft_1(xOffset) {
        return ::jint(-1);
    }
    

    function getTop_1(yOffset) {
        return ::jint(-1);
    }
    

    function scale_1(ratio) {
    }
}


