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

::IndexedBasicArrayListCache <- class(::BaseBasicArrayListCache) {
    static jclassname = "IndexedBasicArrayListCache";
    static jpackage = "org.allbinary.logic.util.cache";
    static jinterfaces = " CacheInterface ";
    commonStrings = null;
    size = 0;
    index = 0;

    function initFields_IndexedBasicArrayListCache() {
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.size = 0;
        this.index = 0;
    }
    

    function createCache_1(size) {
        local indexedBasicArrayListCache = ::IndexedBasicArrayListCache().jinit_IndexedBasicArrayListCache_0();
        indexedBasicArrayListCache.init_1(size);
        return indexedBasicArrayListCache;
    }
    

    function jinit_IndexedBasicArrayListCache_0() {
        ::BaseBasicArrayListCache.jinit_BaseBasicArrayListCache_0.call(this);
        this.initFields_IndexedBasicArrayListCache();
        return this;
    }
    

    function init_1(size) {
        if ((this.size < size)) {
            this.list.ensureCapacity_1(size);
            for (local index = ::jint(size - 1); (index >= this.size); index--) {
                this.addDefault_0();
            }
            this.size = size;
        }
    }
    

    function getAt_1(index) {
        return this.list.objectArray[index];
    }
    

    function addDefault_0() {
    }
    

    function addObject_1(anyType) {
        this.list.add_1(anyType);
    }
    

    function add_1(cacheableInterface) {
        this.list.add_1(cacheableInterface);
    }
    

    function addArray_1(cacheableInterfaces) {
        throw ::Exception().jinit_Exception_1("No Imple");
    }
    

    function clear_0() {
        this.index = 0;
    }
}


