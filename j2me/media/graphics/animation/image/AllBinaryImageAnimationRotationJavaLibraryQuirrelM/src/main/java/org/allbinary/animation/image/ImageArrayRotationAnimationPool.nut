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
// package org.allbinary.animation.image

::ImageArrayRotationAnimationPool <- class(::BasicArrayListResetablePool) {
    static jclassname = "ImageArrayRotationAnimationPool";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " ";
    static jclinitstate = [0, "ImageArrayRotationAnimationPool"];

    function initFields_ImageArrayRotationAnimationPool() {
    }
    function staticGet_IMAGE_ROTATION_ANIMATION_POOL() {
        if (::ImageArrayRotationAnimationPool.jclinitstate[0] != 3) {
            ::jclinit(::ImageArrayRotationAnimationPool);
            if (!("ImageArrayRotationAnimationPool.IMAGE_ROTATION_ANIMATION_POOL" in ::jstatic)) {
                ::jstatic["ImageArrayRotationAnimationPool.IMAGE_ROTATION_ANIMATION_POOL"] <- null;
                ::jstatic["ImageArrayRotationAnimationPool.IMAGE_ROTATION_ANIMATION_POOL"] <- ::ImageArrayRotationAnimationPool().jinit_ImageArrayRotationAnimationPool_1(::ImageArrayRotationAnimationCacheableInterfaceFactory().jinit_ImageArrayRotationAnimationCacheableInterfaceFactory_0());
            }
        }
        return ::jstatic["ImageArrayRotationAnimationPool.IMAGE_ROTATION_ANIMATION_POOL"];
    }
    function staticSet_IMAGE_ROTATION_ANIMATION_POOL(value) {
        if (::ImageArrayRotationAnimationPool.jclinitstate[0] != 3) ::jclinit(::ImageArrayRotationAnimationPool);
        ::jstatic["ImageArrayRotationAnimationPool.IMAGE_ROTATION_ANIMATION_POOL"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ImageArrayRotationAnimationPool, ["IMAGE_ROTATION_ANIMATION_POOL"]);
    }
    

    function jinit_ImageArrayRotationAnimationPool_1(cacheableInterfaceFactoryInterface) {
        if (::ImageArrayRotationAnimationPool.jclinitstate[0] != 3) ::jclinit(::ImageArrayRotationAnimationPool);
        ::BasicArrayListResetablePool.jinit_BasicArrayListResetablePool_1.call(this, cacheableInterfaceFactoryInterface);
        this.initFields_ImageArrayRotationAnimationPool();
        return this;
    }
    

    function getInstance_0() {
        return ::ImageArrayRotationAnimationPool.staticGet_IMAGE_ROTATION_ANIMATION_POOL();
    }
    

    function remove_1(key) {
        local cacheableInterface = ::BasicArrayListResetablePool.remove_1.call(this, key);
        local allBinaryImageRotationAnimationInfo = key;
        local imageArrayRotationAnimationCacheable = (cacheableInterface);
        imageArrayRotationAnimationCacheable.setImageArray_1(allBinaryImageRotationAnimationInfo.getImageArray_0());
        return cacheableInterface;
    }
}


