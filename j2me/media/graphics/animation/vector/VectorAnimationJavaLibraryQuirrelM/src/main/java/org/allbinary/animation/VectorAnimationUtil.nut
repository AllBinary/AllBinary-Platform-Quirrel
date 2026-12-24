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
// package org.allbinary.animation

::VectorAnimationUtil <- class(::JObject) {
    static jclassname = "VectorAnimationUtil";
    static jpackage = "org.allbinary.animation";
    static jinterfaces = " ";
    static jclinitstate = [0, "VectorAnimationUtil"];

    function initFields_VectorAnimationUtil() {
    }
    function staticGet_instance() {
        if (::VectorAnimationUtil.jclinitstate[0] != 3) {
            ::jclinit(::VectorAnimationUtil);
            if (!("VectorAnimationUtil.instance" in ::jstatic)) {
                ::jstatic["VectorAnimationUtil.instance"] <- null;
                ::jstatic["VectorAnimationUtil.instance"] <- ::VectorAnimationUtil().jinit_VectorAnimationUtil_0();
            }
        }
        return ::jstatic["VectorAnimationUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::VectorAnimationUtil.jclinitstate[0] != 3) ::jclinit(::VectorAnimationUtil);
        ::jstatic["VectorAnimationUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::VectorAnimationUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::VectorAnimationUtil.staticGet_instance();
    }
    

    function jinit_VectorAnimationUtil_0() {
        if (::VectorAnimationUtil.jclinitstate[0] != 3) ::jclinit(::VectorAnimationUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_VectorAnimationUtil();
        return this;
    }
    

    function toAnimationArrayFromListOfPointListWithPointsPerFrame_2(vector, pointsPerFrame) {
        local size = vector.size_0();
        local points = ::jnewarray3(size, pointsPerFrame, 2, 0);
        local nextBasicArrayList = null;
        local framePoints = null;
        for (local index = 0; (index < size); index++) {
            nextBasicArrayList = vector.objectArray[index];
            framePoints = this.toFrameArrayFromPointBasicArrayList_1(nextBasicArrayList);
            for (local pointIndex = 0; (pointIndex < framePoints.len()); pointIndex++) {
                points[index][pointIndex][0] = framePoints[pointIndex][0];
                points[index][pointIndex][1] = framePoints[pointIndex][1];
            }
        }
        return points;
    }
    

    function toAnimationArrayFromListOfPointList_1(vector) {
        local size = vector.size_0();
        local points = ::jnewarray3(size, 0, 0, 0);
        local nextBasicArrayList = null;
        local framePoints = null;
        for (local index = 0; (index < size); index++) {
            nextBasicArrayList = vector.objectArray[index];
            framePoints = this.toFrameArrayFromPointBasicArrayList_1(nextBasicArrayList);
            points[index] = ::jnewarray2(framePoints.len(), 2, 0);
            for (local pointIndex = 0; (pointIndex < framePoints.len()); pointIndex++) {
                points[index][pointIndex][0] = framePoints[pointIndex][0];
                points[index][pointIndex][1] = framePoints[pointIndex][1];
            }
        }
        return points;
    }
    

    function toFrameArrayFromPointBasicArrayList_1(list) {
        local points = ::jnewarray2(list.size_0(), 2, 0);
        local size = list.size_0();
        for (local index = 0; (index < size); index++) {
            local nextPoint = list.objectArray[index];
            points[index][0] = nextPoint.getX_0();
            points[index][1] = nextPoint.getY_0();
        }
        return points;
    }
}


