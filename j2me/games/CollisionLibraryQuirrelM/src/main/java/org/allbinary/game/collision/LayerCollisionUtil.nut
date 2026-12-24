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
// package org.allbinary.game.collision

::LayerCollisionUtil <- class(::JObject) {
    static jclassname = "LayerCollisionUtil";
    static jpackage = "org.allbinary.game.collision";
    static jinterfaces = " ";
    static jclinitstate = [0, "LayerCollisionUtil"];
    collisionProcessor = null;

    function initFields_LayerCollisionUtil() {
        ;
    }
    function staticGet_instance() {
        if (::LayerCollisionUtil.jclinitstate[0] != 3) {
            ::jclinit(::LayerCollisionUtil);
            if (!("LayerCollisionUtil.instance" in ::jstatic)) {
                ::jstatic["LayerCollisionUtil.instance"] <- null;
                ::jstatic["LayerCollisionUtil.instance"] <- ::LayerCollisionUtil().jinit_LayerCollisionUtil_0();
            }
        }
        return ::jstatic["LayerCollisionUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::LayerCollisionUtil.jclinitstate[0] != 3) ::jclinit(::LayerCollisionUtil);
        ::jstatic["LayerCollisionUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::LayerCollisionUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::LayerCollisionUtil.staticGet_instance();
    }
    

    function jinit_LayerCollisionUtil_0() {
        if (::LayerCollisionUtil.jclinitstate[0] != 3) ::jclinit(::LayerCollisionUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LayerCollisionUtil();
        local features = ::Features.getInstance_0();
        local gameFeatureFactory = ::GameFeatureFactory.getInstance_0();
        if ((::OpenGLFeatureUtil.getInstance_0().isAnyThreed_0() && !features.isFeature_1(gameFeatureFactory.COLLISIONS_FORCED_TWO_DIMENSIONAL))) {
            this.collisionProcessor = ::CollisionThreedProcessor().jinit_CollisionThreedProcessor_0();
        } else {
            this.collisionProcessor = ::Collision2DProcessor().jinit_Collision2DProcessor_0();
        }
        return this;
    }
    

    function isCollision_2(myLayer, myLayer2) {
        return this.collisionProcessor.isCollision_2(myLayer, myLayer2);
    }
}


