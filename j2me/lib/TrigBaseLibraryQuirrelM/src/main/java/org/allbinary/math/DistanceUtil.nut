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

::DistanceUtil <- class(::JObject) {
    static jclassname = "DistanceUtil";
    static jpackage = "org.allbinary.math";
    static jinterfaces = " ";
    mathUtil = null;

    function initFields_DistanceUtil() {
        this.mathUtil = ::MathUtil.getInstance_0();
    }

    function jinit_DistanceUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_DistanceUtil();
        return this;
    }
    function staticGet_instance() {
        if (!("DistanceUtil.instance" in ::jstatic)) {
            ::jstatic["DistanceUtil.instance"] <- null;
            ::jstatic["DistanceUtil.instance"] <- ::DistanceUtil().jinit_DistanceUtil_0();
        }
        return ::jstatic["DistanceUtil.instance"];
    }
    function staticSet_instance(value) {
        ::jstatic["DistanceUtil.instance"] <- value;
        return value;
    };
    

    function getInstance_0() {
        return ::DistanceUtil.staticGet_instance();
    }
    

    function getDistance_4(x1, y1, x2, y2) {
        local dx = ::jint(x1 - x2);
        local dy = ::jint(y1 - y2);
        return this.mathUtil.sqrt_1(::jint((::jint(dx * dx)) + (::jint(dy * dy))));
    }
}


