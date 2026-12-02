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
// package org.allbinary.logic.util.cache

::BaseCircularPool <- class(::JObject) {
    static jclassname = "BaseCircularPool";
    static jpackage = "org.allbinary.logic.util.cache";
    static jinterfaces = " ";
    circularIndexUtil = null;
    OBJECT_ARRAY = null;

    function initFields_BaseCircularPool() {
        this.circularIndexUtil = ::CircularIndexUtil.staticGet_NULL_CIRCULAR_INDEX_UTIL();
        this.OBJECT_ARRAY = ::NullUtil.getInstance_0().NULL_OBJECT_ARRAY;
    }

    function jinit_BaseCircularPool_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BaseCircularPool();
        return this;
    }
    

    function getNextInstance_0() {
        local anyType = this.OBJECT_ARRAY[this.circularIndexUtil.getIndex_0()];
        this.circularIndexUtil.next_0();
        return anyType;
    }
    

    function init_1(allBinaryObjectFactoryInterface) {
        this.circularIndexUtil.setIndex_1(0);
        local size = this.circularIndexUtil.getSize_0();
        for (local index = 0; (index < size); index++) {
            this.OBJECT_ARRAY[index] = allBinaryObjectFactoryInterface.getInstance_0();
        }
    }
    

    function getInstance_1(index) {
        return this.OBJECT_ARRAY[index];
    }
}


