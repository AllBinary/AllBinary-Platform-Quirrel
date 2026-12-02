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
// package org.allbinary.graphics.j2me.workarea.tools

::Points <- class(::JObject) {
    static jclassname = "Points";
    static jpackage = "org.allbinary.graphics.j2me.workarea.tools";
    static jinterfaces = " PointsInterface ";
    pointVector = null;

    function initFields_Points() {
        ;
    }
    

    function jinit_Points_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Points();
        this.pointVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        return this;
    }
    

    function init_0() {
        this.pointVector.clear_0();
    }
    

    function getPoints_0() {
        return this.pointVector;
    }
    

    function addPoints_1(vector) {
        this.pointVector.addAll2_1(vector);
    }
    

    function isValid_0() {
        if ((this.pointVector.size_0() > 1)) {
            return true;
        } else {
            return false;
        }
    }
    

    function getSize_0() {
        return this.pointVector.size_0();
    }
}


