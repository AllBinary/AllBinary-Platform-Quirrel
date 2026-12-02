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
// package org.allbinary.media.image.comparison.motion

::ConsolidateMotionRectangles <- class(::MotionRectangles) {
    static jclassname = "ConsolidateMotionRectangles";
    static jpackage = "org.allbinary.media.image.comparison.motion";
    static jinterfaces = " ";
    logUtil = null;

    function initFields_ConsolidateMotionRectangles() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    function staticGet_NAME() {
        if (!("ConsolidateMotionRectangles.NAME" in ::jstatic)) {
            ::jstatic["ConsolidateMotionRectangles.NAME"] <- null;
            ::jstatic["ConsolidateMotionRectangles.NAME"] <- "consolidatedMotionRectangles_";
        }
        return ::jstatic["ConsolidateMotionRectangles.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["ConsolidateMotionRectangles.NAME"] <- value;
        return value;
    };
    

    function jinit_ConsolidateMotionRectangles_1(motionRectangles) {
        ::MotionRectangles.jinit_MotionRectangles_2.call(this, ::ConsolidateMotionRectangles.staticGet_NAME(), motionRectangles.getImageComparisonResult_0());
        this.initFields_ConsolidateMotionRectangles();
        local vector = motionRectangles.getVector_0();
        local size = vector.size_0();
        for (local index = 0; (index < size); index++) {
            local motionRectangle = vector.get_1(index);
            vector.add_1(::jcall(motionRectangle, "clone_0"));
        }
        this.consolidateMotionRectangles_0();
        return this;
    }
    

    function consolidateMotionRectangles_0() {
        local vector = this.getVector_0();
        this.logUtil.putF_3(("Start - Size Before: " + ::jstr(vector.size_0())), this, "consolidateMotionRectangleConstraints");
        local removeVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local size = vector.size_0();
        for (local index = 0; (index < size); index++) {
            local motionRectangle = vector.get_1(index);
            for (local i = ::jint(index + 1); (i < vector.size_0()); i++) {
                local motionRectangle2 = vector.get_1(i);
                local rectangle = motionRectangle.getRectangle_0();
                local rectangle2 = motionRectangle2.getRectangle_0();
                local x2 = ::jint(rectangle.x + rectangle.width);
                local y2 = ::jint(rectangle.y + rectangle.height);
                local rightX = ::jint(rectangle2.x + rectangle2.width);
                local bottomY = ::jint(rectangle2.y + rectangle2.height);
                if (((((rectangle.x <= rectangle2.x) && (rectangle.y <= rectangle2.y)) && (x2 >= rightX)) && (y2 >= bottomY))) {
                    removeVector.add_1(motionRectangle2);
                }
            }
        }
        this.remove_1(removeVector);
    }
    

    function remove_1(removeVector) {
        local vector = this.getVector_0();
        local size = removeVector.size_0();
        for (local index = 0; (index < size); index++) {
            vector.remove_1(removeVector.get_1(index));
        }
    }
}


