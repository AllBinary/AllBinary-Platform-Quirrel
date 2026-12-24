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
// package org.allbinary.vector

::PointsUtil <- class(::JObject) {
    static jclassname = "PointsUtil";
    static jpackage = "org.allbinary.vector";
    static jinterfaces = " ";
    static jclinitstate = [0, "PointsUtil"];

    function initFields_PointsUtil() {
    }

    function jinit_PointsUtil_0() {
        if (::PointsUtil.jclinitstate[0] != 3) ::jclinit(::PointsUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PointsUtil();
        return this;
    }
    function staticGet_instance() {
        if (::PointsUtil.jclinitstate[0] != 3) {
            ::jclinit(::PointsUtil);
            if (!("PointsUtil.instance" in ::jstatic)) {
                ::jstatic["PointsUtil.instance"] <- null;
                ::jstatic["PointsUtil.instance"] <- ::PointsUtil().jinit_PointsUtil_0();
            }
        }
        return ::jstatic["PointsUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::PointsUtil.jclinitstate[0] != 3) ::jclinit(::PointsUtil);
        ::jstatic["PointsUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::PointsUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::PointsUtil.staticGet_instance();
    }
    

    function adjustXY_3(points, x, y) {
        local size = points.len();
        local newPoints = ::jnewarray3(size, 0, 0, 0);
        for (local index = 0; (index < size); index++) {
            local size2 = points[index].len();
            newPoints[index] = ::jnewarray2(size2, 2, 0);
            for (local index2 = 0; (index2 < size2); index2++) {
                if ((points[index][index2][0] != 1000)) {
                    newPoints[index][index2][0] = ::jint(points[index][index2][0] + x);
                    newPoints[index][index2][1] = ::jint(points[index][index2][1] + y);
                } else {
                    newPoints[index][index2][0] = 1000;
                    newPoints[index][index2][1] = 1000;
                }
            }
        }
        return newPoints;
    }
    

    function adjust_2(points, both) {
        return this.adjust_3(points, both, both);
    }
    

    function adjust_3(points, x, y) {
        local newPoints = ::jnewarray2(points.len(), 2, 0);
        for (local index2 = 0; (index2 < points.len()); index2++) {
            if ((points[index2][0] != 1000)) {
                newPoints[index2][0] = ::jint(points[index2][0] + x);
                newPoints[index2][1] = ::jint(points[index2][1] + y);
            } else {
                newPoints[index2][0] = 1000;
                newPoints[index2][1] = 1000;
            }
        }
        return newPoints;
    }
}


