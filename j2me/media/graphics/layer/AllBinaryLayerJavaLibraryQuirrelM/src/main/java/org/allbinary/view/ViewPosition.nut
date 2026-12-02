/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.view

::ViewPosition <- class(::ViewPositionBase) {
    static jclassname = "ViewPosition";
    static jpackage = "org.allbinary.view";
    static jinterfaces = " ";
    allbinaryLayer = null;

    function initFields_ViewPosition() {
        this.allbinaryLayer = ::AllBinaryLayer.staticGet_NULL_ALLBINARY_LAYER();
    }
    

    function getInstanceD_0() {
        return ::ViewPosition().jinit_ViewPosition_3(0, 0, 0);
    }
    

    function jinit_ViewPosition_3(x, y, z) {
        ::ViewPositionBase.jinit_ViewPositionBase_3.call(this, x, y, z);
        this.initFields_ViewPosition();
        return this;
    }
    

    function getX_0() {
        return this.allbinaryLayer.getXP_0();
    }
    

    function getY_0() {
        return this.allbinaryLayer.getYP_0();
    }
    

    function getZ_0() {
        return this.allbinaryLayer.getZP_0();
    }
    

    function getX2_0() {
        return ::jint(this.getX_0() + this.allbinaryLayer.getWidth_0());
    }
    

    function getY2_0() {
        return ::jint(this.getY_0() + this.allbinaryLayer.getHeight_0());
    }
    

    function getZ2_0() {
        return ::jint(((this.getZ_0() + this.allbinaryLayer.getDepth_0())));
    }
    

    function setAllbinaryLayer_1(allbinaryLayer) {
        this.allbinaryLayer = allbinaryLayer;
    }
}


