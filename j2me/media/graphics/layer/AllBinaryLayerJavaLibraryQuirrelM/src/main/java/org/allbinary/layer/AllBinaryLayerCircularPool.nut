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
// package org.allbinary.layer

::AllBinaryLayerCircularPool <- class(::BaseCircularPool) {
    static jclassname = "AllBinaryLayerCircularPool";
    static jpackage = "org.allbinary.layer";
    static jinterfaces = " ";

    function initFields_AllBinaryLayerCircularPool() {
    }
    

    function jinit_AllBinaryLayerCircularPool_0() {
        ::BaseCircularPool.jinit_BaseCircularPool_0.call(this);
        this.initFields_AllBinaryLayerCircularPool();
        return this;
    }
    

    function initAllBinaryLayerCircularPool_2(allbinaryLayerFactoryInterface, total) {
        this.circularIndexUtil = ::CircularIndexUtil.createInstance_1(total);
        this.OBJECT_ARRAY = ::jnewarray(total, null);
        for (local localIndex = 0; (localIndex < total); localIndex++) {
            this.OBJECT_ARRAY[localIndex] = allbinaryLayerFactoryInterface.getInstance_0();
        }
    }
}


