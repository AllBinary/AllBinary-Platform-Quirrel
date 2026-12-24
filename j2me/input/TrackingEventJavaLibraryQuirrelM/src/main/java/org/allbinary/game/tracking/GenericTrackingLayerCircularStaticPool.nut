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
// package org.allbinary.game.tracking

::GenericTrackingLayerCircularStaticPool <- class(::AllBinaryLayerCircularPool) {
    static jclassname = "GenericTrackingLayerCircularStaticPool";
    static jpackage = "org.allbinary.game.tracking";
    static jinterfaces = " ";
    static jclinitstate = [0, "GenericTrackingLayerCircularStaticPool"];

    function initFields_GenericTrackingLayerCircularStaticPool() {
    }
    function staticGet_SINGLETON() {
        if (::GenericTrackingLayerCircularStaticPool.jclinitstate[0] != 3) {
            ::jclinit(::GenericTrackingLayerCircularStaticPool);
            if (!("GenericTrackingLayerCircularStaticPool.SINGLETON" in ::jstatic)) {
                ::jstatic["GenericTrackingLayerCircularStaticPool.SINGLETON"] <- null;
                ::jstatic["GenericTrackingLayerCircularStaticPool.SINGLETON"] <- ::GenericTrackingLayerCircularStaticPool().jinit_GenericTrackingLayerCircularStaticPool_0();
            }
        }
        return ::jstatic["GenericTrackingLayerCircularStaticPool.SINGLETON"];
    }
    function staticSet_SINGLETON(value) {
        if (::GenericTrackingLayerCircularStaticPool.jclinitstate[0] != 3) ::jclinit(::GenericTrackingLayerCircularStaticPool);
        ::jstatic["GenericTrackingLayerCircularStaticPool.SINGLETON"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GenericTrackingLayerCircularStaticPool, ["SINGLETON"]);
    }
    

    function jinit_GenericTrackingLayerCircularStaticPool_0() {
        if (::GenericTrackingLayerCircularStaticPool.jclinitstate[0] != 3) ::jclinit(::GenericTrackingLayerCircularStaticPool);
        ::AllBinaryLayerCircularPool.jinit_AllBinaryLayerCircularPool_0.call(this);
        this.initFields_GenericTrackingLayerCircularStaticPool();
        return this;
    }
    

    function getInstance_0() {
        return ::GenericTrackingLayerCircularStaticPool.staticGet_SINGLETON();
    }
}


