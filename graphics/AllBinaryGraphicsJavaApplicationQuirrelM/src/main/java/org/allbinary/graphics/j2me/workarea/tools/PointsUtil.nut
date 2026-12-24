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
// package org.allbinary.graphics.j2me.workarea.tools

::PointsUtil <- class(::JObject) {
    static jclassname = "PointsUtil";
    static jpackage = "org.allbinary.graphics.j2me.workarea.tools";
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
    

    function doTransforms_3(pointVector, angle, fulcrumPoint) {
        return ::VectorRotationGenerator.getInstance_0().getListAtAngle_4(fulcrumPoint.getX_0(), fulcrumPoint.getY_0(), pointVector, ::AngleFactory.getInstance_0().getAt_1(::jcall(angle, "intValue_0")));
    }
}


