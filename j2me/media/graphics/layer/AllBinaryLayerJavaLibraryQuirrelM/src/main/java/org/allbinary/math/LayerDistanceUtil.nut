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
// package org.allbinary.math

::LayerDistanceUtil <- class(::JObject) {
    static jclassname = "LayerDistanceUtil";
    static jpackage = "org.allbinary.math";
    static jinterfaces = " ";
    static jclinitstate = [0, "LayerDistanceUtil"];
    mathUtil = null;

    function initFields_LayerDistanceUtil() {
        this.mathUtil = ::MathUtil.getInstance_0();
    }

    function jinit_LayerDistanceUtil_0() {
        if (::LayerDistanceUtil.jclinitstate[0] != 3) ::jclinit(::LayerDistanceUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LayerDistanceUtil();
        return this;
    }
    function staticGet_instance() {
        if (::LayerDistanceUtil.jclinitstate[0] != 3) {
            ::jclinit(::LayerDistanceUtil);
            if (!("LayerDistanceUtil.instance" in ::jstatic)) {
                ::jstatic["LayerDistanceUtil.instance"] <- null;
                ::jstatic["LayerDistanceUtil.instance"] <- ::LayerDistanceUtil().jinit_LayerDistanceUtil_0();
            }
        }
        return ::jstatic["LayerDistanceUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::LayerDistanceUtil.jclinitstate[0] != 3) ::jclinit(::LayerDistanceUtil);
        ::jstatic["LayerDistanceUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::LayerDistanceUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::LayerDistanceUtil.staticGet_instance();
    }
    

    function getDistance_2(layerInterface, layerInterface2) {
        local dx = ::jint((::jint(layerInterface.getXP_0() + layerInterface.getHalfWidth_0())) - (::jint(layerInterface2.getXP_0() + layerInterface2.getHalfWidth_0())));
        local dy = ::jint((::jint(layerInterface.getYP_0() + layerInterface.getHalfHeight_0())) - (::jint(layerInterface2.getYP_0() + layerInterface2.getHalfHeight_0())));
        return this.mathUtil.sqrt_1(::jint((::jint(dx * dx)) + (::jint(dy * dy))));
    }
    

    function getDistance3D_2(layerInterface, layerInterface2) {
        local dx = ::jint((::jint(layerInterface.getXP_0() + layerInterface.getHalfWidth_0())) - (::jint(layerInterface2.getXP_0() + layerInterface2.getHalfWidth_0())));
        local dy = ::jint((::jint(layerInterface.getYP_0() + layerInterface.getHalfHeight_0())) - (::jint(layerInterface2.getYP_0() + layerInterface2.getHalfHeight_0())));
        local dz = ::jint((::jint(layerInterface.getZP_0() + layerInterface.getHalfDepth_0())) - (::jint(layerInterface2.getZP_0() + layerInterface2.getHalfDepth_0())));
        return this.mathUtil.sqrt_1(::jint(::jint((::jint(dx * dx)) + (::jint(dy * dy))) + (::jint(dz * dz))));
    }
    

    function getDistanceAt_2(layerInterface, point) {
        local dx = ::jint(layerInterface.getXP_0() - point.getX_0());
        local dy = ::jint(layerInterface.getYP_0() - point.getY_0());
        return this.mathUtil.sqrt_1(::jint((::jint(dx * dx)) + (::jint(dy * dy))));
    }
}


