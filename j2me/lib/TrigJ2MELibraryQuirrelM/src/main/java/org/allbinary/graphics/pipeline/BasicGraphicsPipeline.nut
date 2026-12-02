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
// package org.allbinary.graphics.pipeline

::BasicGraphicsPipeline <- class(::JObject) {
    static jclassname = "BasicGraphicsPipeline";
    static jpackage = "org.allbinary.graphics.pipeline";
    static jinterfaces = " ";
    pointBasicArrayList = null;
    noDecimalTrigTable = null;

    function initFields_BasicGraphicsPipeline() {
        ;
        this.noDecimalTrigTable = ::NoDecimalTrigTable.getInstance_0();
    }
    

    function jinit_BasicGraphicsPipeline_1(points) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BasicGraphicsPipeline();
        this.pointBasicArrayList = points;
        return this;
    }
    

    function setInitMatrix_1(points) {
        this.pointBasicArrayList = points;
    }
    

    function createMatrix_0() {
    }
    

    function translate_2(x, y) {
        local newBasicArrayList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local size = this.pointBasicArrayList.size_0();
        local pointFactory = ::PointFactory.getInstance_0();
        local secondPoint = null;
        for (local index = 0; (index < size); index++) {
            secondPoint = this.pointBasicArrayList.objectArray[index];
            if ((secondPoint.getX_0() != 1000)) {
                newBasicArrayList.add_1(pointFactory.createXY_2(::jint(secondPoint.getX_0() + x), ::jint(secondPoint.getY_0() + y)));
            } else {
                newBasicArrayList.add_1(secondPoint);
            }
        }
        this.pointBasicArrayList = newBasicArrayList;
    }
    

    function rotateToAngle_1(angle) {
        this.rotate_1(::jint(angle.getValue_0()));
    }
    

    function rotate_1(angle) {
        local newBasicArrayList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local secondPoint = null;
        local y = 0;
        local secondX = 0;
        local secondY = 0;
        local point = null;
        local pointFactory = ::PointFactory.getInstance_0();
        local size = this.pointBasicArrayList.size_0();
        local sin = 0;
        local cos = 0;
        for (local index = 0; (index < size); index++) {
            secondPoint = this.pointBasicArrayList.objectArray[index];
            if ((secondPoint.getX_0() != 1000)) {
                sin = this.noDecimalTrigTable.sin_1(angle);
                cos = this.noDecimalTrigTable.cos_1(angle);
                y = (secondPoint.getY_0() * sin);
                secondX = (((secondPoint.getX_0() * cos)) - y);
                secondY = (((secondPoint.getX_0() * sin)) + ((secondPoint.getY_0() * cos)));
                point = pointFactory.createXY_2(::jint(::jint(secondX) / 10000), ::jint(::jint(secondY) / 10000));
                newBasicArrayList.add_1(point);
            } else {
                newBasicArrayList.add_1(secondPoint);
            }
        }
        this.pointBasicArrayList = newBasicArrayList;
    }
    

    function mirror_1(width) {
        local pointFactory = ::PointFactory.getInstance_0();
        local halfWidth = ((width >> (1 & 31)));
        local newBasicArrayList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local secondPoint = null;
        local newX = 0;
        local point = null;
        local size = this.pointBasicArrayList.size_0();
        for (local index = 0; (index < size); index++) {
            secondPoint = this.pointBasicArrayList.objectArray[index];
            if ((secondPoint.getX_0() != 1000)) {
                newX = 0;
                if ((secondPoint.getX_0() > halfWidth)) {
                    newX = ::jint(halfWidth - (::jint(secondPoint.getX_0() - halfWidth)));
                } else {
                    newX = ::jint(halfWidth + (::jint(halfWidth - secondPoint.getX_0())));
                }
                point = pointFactory.createXY_2(newX, secondPoint.getY_0());
                newBasicArrayList.add_1(point);
            } else {
                newBasicArrayList.add_1(secondPoint);
            }
        }
        this.pointBasicArrayList = newBasicArrayList;
    }
    

    function getMatrix_0() {
        return this.pointBasicArrayList;
    }
}


