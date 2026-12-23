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

::BasicArrayListPool <- class(::AbstractArrayListPool) {
    static jclassname = "BasicArrayListPool";
    static jpackage = "org.allbinary.logic.util.cache";
    static jinterfaces = " ";

    function initFields_BasicArrayListPool() {
    }
    

    function jinit_BasicArrayListPool_1(cacheableInterfaceFactoryInterface) {
        ::AbstractArrayListPool.jinit_AbstractArrayListPool_1.call(this, cacheableInterfaceFactoryInterface);
        this.initFields_BasicArrayListPool();
        return this;
    }
    

    function clear_0() {
        this.buffers.clear_0();
    }
    

    function remove_1(key) {
        local size = this.buffers.size_0();
        if ((size > 0)) {
            return this.buffers.removeAt_1(::jint(size - 1));
        } else {
            return this.cacheableInterfaceFactoryInterface.getInstance_1(key);
        }
    }
    

    function addAll_1(usedList) {
        for (local index = usedList.size_0(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            local anyType = usedList.objectArray[index];
            this.add_1(anyType);
        }
        usedList.clear_0();
    }
    

    function releaseUsedBackToPool_1(usedList) {
        for (local index = usedList.size_0(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            local list = usedList.objectArray[index];
            if ((list.size_0() == 0)) {
                usedList.removeAt_1(index);
                this.add_1(list);
            }
        }
    }
}


