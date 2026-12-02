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

::BasicArrayListResetablePool <- class(::AbstractArrayListPool) {
    static jclassname = "BasicArrayListResetablePool";
    static jpackage = "org.allbinary.logic.util.cache";
    static jinterfaces = " ";

    function initFields_BasicArrayListResetablePool() {
    }
    

    function jinit_BasicArrayListResetablePool_1(cacheableInterfaceFactoryInterface) {
        ::AbstractArrayListPool.jinit_AbstractArrayListPool_1.call(this, cacheableInterfaceFactoryInterface);
        this.initFields_BasicArrayListResetablePool();
        return this;
    }
    

    function clear_0() {
    }
    

    function remove_1(key) {
        local size = this.buffers.size_0();
        if ((size > 0)) {
            return this.buffers.removeAt_1(::jint(size - 1));
        } else {
            return this.cacheableInterfaceFactoryInterface.getInstance_1(key);
        }
    }
}


