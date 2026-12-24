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

::VectorRotationGenerator <- class(::JObject) {
    static jclassname = "VectorRotationGenerator";
    static jpackage = "org.allbinary.animation";
    static jinterfaces = " ";
    static jclinitstate = [0, "VectorRotationGenerator"];
    logUtil = null;
    vectorAnimationUtil = null;
    angleFactory = null;

    function initFields_VectorRotationGenerator() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.vectorAnimationUtil = ::VectorAnimationUtil.getInstance_0();
        this.angleFactory = ::AngleFactory.getInstance_0();
    }
    function staticGet_instance() {
        if (::VectorRotationGenerator.jclinitstate[0] != 3) {
            ::jclinit(::VectorRotationGenerator);
            if (!("VectorRotationGenerator.instance" in ::jstatic)) {
                ::jstatic["VectorRotationGenerator.instance"] <- null;
                ::jstatic["VectorRotationGenerator.instance"] <- ::VectorRotationGenerator().jinit_VectorRotationGenerator_0();
            }
        }
        return ::jstatic["VectorRotationGenerator.instance"];
    }
    function staticSet_instance(value) {
        if (::VectorRotationGenerator.jclinitstate[0] != 3) ::jclinit(::VectorRotationGenerator);
        ::jstatic["VectorRotationGenerator.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::VectorRotationGenerator, ["instance"]);
    }
    

    function getInstance_0() {
        return ::VectorRotationGenerator.staticGet_instance();
    }
    

    function jinit_VectorRotationGenerator_0() {
        if (::VectorRotationGenerator.jclinitstate[0] != 3) ::jclinit(::VectorRotationGenerator);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_VectorRotationGenerator();
        return this;
    }
    

    function getInstance_1(vectorRotationInfo) {
        return this.getInstanceFrames_4(vectorRotationInfo.getWidth_0(), vectorRotationInfo.getHeight_0(), vectorRotationInfo.getPoints_0(), vectorRotationInfo.getTotalFrames_0());
    }
    

    function getInstanceFrames_4(width, height, points, frames) {
        try {
            local totalAngle = this.angleFactory.TOTAL_ANGLE;
            local angleIncrement = ::jint(::jint(totalAngle) / frames);
            local pointsBasicArrayList = ::BasicArrayListS().jinit_BasicArrayListS_1(::jint(::jint(totalAngle) / angleIncrement));
            local pointBasicArrayList = ::BasicArrayListS().jinit_BasicArrayListS_1(points.len());
            local pointFactory = ::PointFactory.getInstance_0();
            local size = points.len();
            for (local index = 0; (index < size); index++) {
                pointBasicArrayList.add_1(pointFactory.createXY_2(points[index][0], points[index][1]));
            }
            local index = 0;
            while ((index < ::jint(totalAngle))) {
                pointsBasicArrayList.add_1(this.getListAtAngle_4(width, height, pointBasicArrayList, this.angleFactory.getAt_1(index)));
                index = ::jint(index + angleIncrement);
            }
            local newPoints = this.vectorAnimationUtil.toAnimationArrayFromListOfPointListWithPointsPerFrame_2(pointsBasicArrayList, pointBasicArrayList.size_0());
            return newPoints;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            return ::NullUtil.getInstance_0().NULL_INT_ARRAY_ARRAY_ARRAY;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function getListAtAngle_4(width, height, pointBasicArrayList, angle) {
        local graphicsPipe = ::BasicGraphicsPipeline().jinit_BasicGraphicsPipeline_1(pointBasicArrayList);
        graphicsPipe.createMatrix_0();
        graphicsPipe.translate_2(::jint(-((width >> (1 & 31)))), ::jint(-((height >> (1 & 31)))));
        graphicsPipe.rotateToAngle_1(angle);
        graphicsPipe.translate_2(((width >> (1 & 31))), ((height >> (1 & 31))));
        return graphicsPipe.getMatrix_0();
    }
}


