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

::VectorMirrorGenerator <- class(::JObject) {
    static jclassname = "VectorMirrorGenerator";
    static jpackage = "org.allbinary.animation";
    static jinterfaces = " ";
    static jclinitstate = [0, "VectorMirrorGenerator"];
    logUtil = null;
    vectorAnimationUtil = null;

    function initFields_VectorMirrorGenerator() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.vectorAnimationUtil = ::VectorAnimationUtil.getInstance_0();
    }
    function staticGet_instance() {
        if (::VectorMirrorGenerator.jclinitstate[0] != 3) {
            ::jclinit(::VectorMirrorGenerator);
            if (!("VectorMirrorGenerator.instance" in ::jstatic)) {
                ::jstatic["VectorMirrorGenerator.instance"] <- null;
                ::jstatic["VectorMirrorGenerator.instance"] <- ::VectorMirrorGenerator().jinit_VectorMirrorGenerator_0();
            }
        }
        return ::jstatic["VectorMirrorGenerator.instance"];
    }
    function staticSet_instance(value) {
        if (::VectorMirrorGenerator.jclinitstate[0] != 3) ::jclinit(::VectorMirrorGenerator);
        ::jstatic["VectorMirrorGenerator.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::VectorMirrorGenerator, ["instance"]);
    }
    

    function getInstance_0() {
        return ::VectorMirrorGenerator.staticGet_instance();
    }
    

    function jinit_VectorMirrorGenerator_0() {
        if (::VectorMirrorGenerator.jclinitstate[0] != 3) ::jclinit(::VectorMirrorGenerator);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_VectorMirrorGenerator();
        return this;
    }
    

    // jquirrel overload: [] int
    function getInstance_2_jo1(points, width) {
        try {
            local pointFactory = ::PointFactory.getInstance_0();
            local pointBasicArrayList = null;
            local nextPoints = null;
            local size2 = 0;
            local size = points.len();
            local pointsBasicArrayList = ::BasicArrayListS().jinit_BasicArrayListS_1(size);
            for (local frame = 0; (frame < size); frame++) {
                nextPoints = points[frame];
                size2 = nextPoints.len();
                pointBasicArrayList = ::BasicArrayListS().jinit_BasicArrayListS_1(size2);
                for (local index = 0; (index < size2); index++) {
                    pointBasicArrayList.add_1(pointFactory.createXY_2(nextPoints[index][0], nextPoints[index][1]));
                }
                pointsBasicArrayList.add_1(pointBasicArrayList);
            }
            for (local index = 0; (index < points.len()); index++) {
                pointsBasicArrayList.add_1(this.getInstance_2(pointsBasicArrayList.objectArray[index], width));
            }
            local newPoints = this.vectorAnimationUtil.toAnimationArrayFromListOfPointList_1(pointsBasicArrayList);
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
    

    // jquirrel overload: BasicArrayList int
    function getInstance_2_jo2(pointBasicArrayList, width) {
        local graphicsPipe = ::BasicGraphicsPipeline().jinit_BasicGraphicsPipeline_1(pointBasicArrayList);
        graphicsPipe.createMatrix_0();
        graphicsPipe.mirror_1(width);
        return graphicsPipe.getMatrix_0();
    }

    // Quirrel: Java overloads of getInstance_2 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function getInstance_2(jarg0, jarg1) {
        if (::jquirreloverload([jarg0, jarg1], "[] int")) return this.getInstance_2_jo1(jarg0, jarg1);
        return this.getInstance_2_jo2(jarg0, jarg1);
    }
}


