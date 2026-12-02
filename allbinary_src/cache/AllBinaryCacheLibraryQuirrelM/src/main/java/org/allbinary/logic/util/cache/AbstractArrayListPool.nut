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

::AbstractArrayListPool <- class(::JObject) {
    static jclassname = "AbstractArrayListPool";
    static jpackage = "org.allbinary.logic.util.cache";
    static jinterfaces = " PoolInterface ";
    commonStrings = null;
    buffers = null;
    cacheableInterfaceFactoryInterface = null;

    function initFields_AbstractArrayListPool() {
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.buffers = ::BasicArrayListD().jinit_BasicArrayListD_0();
        ;
    }
    

    function jinit_AbstractArrayListPool_1(cacheableInterfaceFactoryInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AbstractArrayListPool();
        this.cacheableInterfaceFactoryInterface = cacheableInterfaceFactoryInterface;
        return this;
    }
    

    function clear_0() {
        throw ::Exception().jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED);
    }
    

    function remove_1(key) {
        throw ::Exception().jinit_Exception_1(this.commonStrings.NOT_IMPLEMENTED);
    }
    

    function add_1(cacheableInterface) {
        this.buffers.add_1(cacheableInterface);
    }
    

    function addArray_1(cacheableInterfaces) {
        for (local index = 0; (index < cacheableInterfaces.len()); index++) {
            this.buffers.add_1(cacheableInterfaces[index]);
        }
    }
}


