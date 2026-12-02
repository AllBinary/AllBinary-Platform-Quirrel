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
// package org.allbinary.logic.util.event

::AllBinaryEventCircularPool <- class(::BaseCircularPool) {
    static jclassname = "AllBinaryEventCircularPool";
    static jpackage = "org.allbinary.logic.util.event";
    static jinterfaces = " ";

    function initFields_AllBinaryEventCircularPool() {
    }
    

    function jinit_AllBinaryEventCircularPool_1(max) {
        ::BaseCircularPool.jinit_BaseCircularPool_0.call(this);
        this.initFields_AllBinaryEventCircularPool();
        this.OBJECT_ARRAY = ::jnewarray(max, null);
        this.circularIndexUtil = ::CircularIndexUtil.createInstance_1(max);
        return this;
    }
    

    function initAllBinaryEventCircularPool_1(allBinaryEventObjectFactoryInterface) {
        this.circularIndexUtil.setIndex_1(0);
        local size = this.circularIndexUtil.getSize_0();
        for (local index = 0; (index < size); index++) {
            this.OBJECT_ARRAY[index] = allBinaryEventObjectFactoryInterface.getInstance_0();
        }
    }
}


