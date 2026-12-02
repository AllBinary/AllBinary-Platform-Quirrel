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

::BasicArrayListCacheable <- class(::BasicArrayListD) {
    static jclassname = "BasicArrayListCacheable";
    static jpackage = "org.allbinary.logic.util.cache";
    static jinterfaces = " CacheableInterface ";

    function initFields_BasicArrayListCacheable() {
    }

    function jinit_BasicArrayListCacheable_0() {
        ::BasicArrayListD.jinit_BasicArrayListD_0.call(this);
        this.initFields_BasicArrayListCacheable();
        return this;
    }
    

    function getKey_0() {
        return ::StringUtil.getInstance_0().EMPTY_STRING;
    }
}


