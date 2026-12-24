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

::VectorExplosionGenerator <- class(::JObject) {
    static jclassname = "VectorExplosionGenerator";
    static jpackage = "org.allbinary.animation";
    static jinterfaces = " ";
    static jclinitstate = [0, "VectorExplosionGenerator"];
    RANDOM = null;
    ROTATION = null;
    vectorAnimationUtil = null;
    randomRotationFactory = null;

    function initFields_VectorExplosionGenerator() {
        this.RANDOM = ::VectorExplosionType().jinit_VectorExplosionType_0();
        this.ROTATION = ::VectorExplosionType().jinit_VectorExplosionType_0();
        this.vectorAnimationUtil = ::VectorAnimationUtil.getInstance_0();
        this.randomRotationFactory = ::RandomRotationFactory.getInstance_0();
    }
    function staticGet_instance() {
        if (::VectorExplosionGenerator.jclinitstate[0] != 3) {
            ::jclinit(::VectorExplosionGenerator);
            if (!("VectorExplosionGenerator.instance" in ::jstatic)) {
                ::jstatic["VectorExplosionGenerator.instance"] <- null;
                ::jstatic["VectorExplosionGenerator.instance"] <- ::VectorExplosionGenerator().jinit_VectorExplosionGenerator_0();
            }
        }
        return ::jstatic["VectorExplosionGenerator.instance"];
    }
    function staticSet_instance(value) {
        if (::VectorExplosionGenerator.jclinitstate[0] != 3) ::jclinit(::VectorExplosionGenerator);
        ::jstatic["VectorExplosionGenerator.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::VectorExplosionGenerator, ["instance"]);
    }
    

    function getInstance_0() {
        return ::VectorExplosionGenerator.staticGet_instance();
    }
    

    function jinit_VectorExplosionGenerator_0() {
        if (::VectorExplosionGenerator.jclinitstate[0] != 3) ::jclinit(::VectorExplosionGenerator);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_VectorExplosionGenerator();
        return this;
    }
    

    function createList_3(list, howMuch, type_) {
        local point = null;
        local size = list.size_0();
        local points = ::jnewarray2(size, 2, 0);
        for (local index = 0; (index < size); index++) {
            point = list.objectArray[index];
            points[index][0] = point.getX_0();
            points[index][1] = point.getY_0();
        }
        return this.createListFromPoints_4(list, points, howMuch, type_);
    }
    

    function getInstance_3(points, howMuch, type_) {
        local pointsBasicArrayList = this.getInstanceStartFrame_4(points, howMuch, type_, true);
        local tempBasicArrayList = pointsBasicArrayList.objectArray[0];
        local newPoints = this.vectorAnimationUtil.toAnimationArrayFromListOfPointListWithPointsPerFrame_2(pointsBasicArrayList, tempBasicArrayList.size_0());
        return newPoints;
    }
    

    function getInstanceStartFrame_4(points, howMuch, type_, startFrame) {
        try {
            local pointsBasicArrayList = ::BasicArrayListS().jinit_BasicArrayListS_1(howMuch);
            pointsBasicArrayList.add_1(this.createPointsBasicArrayList_1(points));
            local frameIndex = 0;
            local tempBasicArrayList = null;
            local pointBasicArrayList = null;
            while ((frameIndex < howMuch)) {
                tempBasicArrayList = pointsBasicArrayList.objectArray[frameIndex];
                pointBasicArrayList = this.createListFromPoints_4(tempBasicArrayList, points, howMuch, type_);
                pointsBasicArrayList.add_1(pointBasicArrayList);
                frameIndex += (frameIndex != 2147483647 ? 1 : -4294967295);
            }
            if (!startFrame) {
                pointsBasicArrayList.removeAt_1(0);
            }
            return pointsBasicArrayList;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            throw e;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function createListFromPoints_4(tempBasicArrayList, points, howMuch, type_) {
        local index = 0;
        local pointBasicArrayList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local sectionBasicArrayList = null;
        while ((index < points.len())) {
            sectionBasicArrayList = ::BasicArrayListD().jinit_BasicArrayListD_0();
            while ((points[index][0] != 1000)) {
                sectionBasicArrayList.add_1(tempBasicArrayList.objectArray[index]);
                index += (index != 2147483647 ? 1 : -4294967295);
                if ((index >= points.len())) {
                    break;
                }
            }
            sectionBasicArrayList = ::RandomTranslation.getInstance_2(sectionBasicArrayList, howMuch);
            if ((type_ == this.ROTATION)) {
                sectionBasicArrayList = this.randomRotationFactory.getInstanceList_2(sectionBasicArrayList, howMuch);
            }
            local size = sectionBasicArrayList.size_0();
            for (local index2 = 0; (index2 < size); index2++) {
                pointBasicArrayList.add_1(sectionBasicArrayList.objectArray[index2]);
            }
            if ((index >= points.len())) {
                break;
            } else if ((points[index][0] == 1000)) {
                pointBasicArrayList.add_1(tempBasicArrayList.objectArray[index]);
                index += (index != 2147483647 ? 1 : -4294967295);
            }
        }
        return pointBasicArrayList;
    }
    

    function createPointsBasicArrayList_1(points) {
        if ((points.len() == 0)) {
            throw ::Exception().jinit_Exception_1("Not Points Provided");
        }
        local firstPointBasicArrayList = ::BasicArrayListS().jinit_BasicArrayListS_1(points.len());
        local pointFactory = ::PointFactory.getInstance_0();
        for (local index = 0; (index < points.len()); index++) {
            firstPointBasicArrayList.add_1(pointFactory.createXY_2(points[index][0], points[index][1]));
        }
        return firstPointBasicArrayList;
    }
}


