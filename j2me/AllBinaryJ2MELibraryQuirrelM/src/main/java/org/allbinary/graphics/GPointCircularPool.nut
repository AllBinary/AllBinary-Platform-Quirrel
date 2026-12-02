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
// package org.allbinary.graphics

::GPointCircularPool <- class(::BaseCircularPool) {
    static jclassname = "GPointCircularPool";
    static jpackage = "org.allbinary.graphics";
    static jinterfaces = " ";

    function initFields_GPointCircularPool() {
    }
    

    function jinit_GPointCircularPool_1(size) {
        ::BaseCircularPool.jinit_BaseCircularPool_0.call(this);
        this.initFields_GPointCircularPool();
        this.circularIndexUtil = ::CircularIndexUtil.createInstance_1(size);
        this.OBJECT_ARRAY = ::jnewarray(size, null);
        for (local index = ::jint(size - 1); (index >= 0); index--) {
            this.OBJECT_ARRAY[index] = ::CustomGPoint.getInstance3_2(0, 0);
        }
        return this;
    }
}


