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

::PointsDomUtil <- class(::JObject) {
    static jclassname = "PointsDomUtil";
    static jpackage = "org.allbinary.graphics.j2me.workarea.tools";
    static jinterfaces = " ";
    static jclinitstate = [0, "PointsDomUtil"];
    LINES = null;
    POINTONE = null;
    POINTTWO = null;
    ROTATEDPOINTONE = null;
    ROTATEDPOINTTWO = null;
    LINE = null;

    function initFields_PointsDomUtil() {
        this.LINES = "lines";
        this.POINTONE = "pointOne";
        this.POINTTWO = "pointTwo";
        this.ROTATEDPOINTONE = "rotatedPointOne";
        this.ROTATEDPOINTTWO = "rotatedPointTwo";
        this.LINE = "line";
    }

    function jinit_PointsDomUtil_0() {
        if (::PointsDomUtil.jclinitstate[0] != 3) ::jclinit(::PointsDomUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PointsDomUtil();
        return this;
    }
    function staticGet_instance() {
        if (::PointsDomUtil.jclinitstate[0] != 3) {
            ::jclinit(::PointsDomUtil);
            if (!("PointsDomUtil.instance" in ::jstatic)) {
                ::jstatic["PointsDomUtil.instance"] <- null;
                ::jstatic["PointsDomUtil.instance"] <- ::PointsDomUtil().jinit_PointsDomUtil_0();
            }
        }
        return ::jstatic["PointsDomUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::PointsDomUtil.jclinitstate[0] != 3) ::jclinit(::PointsDomUtil);
        ::jstatic["PointsDomUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::PointsDomUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::PointsDomUtil.staticGet_instance();
    }
    

    function toDom_2(canvasDom, pointVector) {
        local tempPointVector = ::PointsUtil.getInstance_0().doTransforms_3(pointVector, canvasDom.getAngle_0(), ::PointFactory.getInstance_0().createXY_2(canvasDom.getDimension_0().getWidth_0(), canvasDom.getDimension_0().getHeight_0()));
        local document = ::WorkAreaJPanel.getDocument_0();
        local linesNode = document.createElement_1(this.LINES);
        local size2 = tempPointVector.size_0();
        local size = pointVector.size_0();
        local firstPoint = null;
        local rotatedFirstPoint = null;
        local index = 0;
        if (((index < size) && (index < size2))) {
            rotatedFirstPoint = tempPointVector.get_1(index);
            firstPoint = pointVector.get_1(index);
            index += (index != 2147483647 ? 1 : -4294967295);
        }
        while (((index < size) && (index < size2))) {
            local lineNode = document.createElement_1(this.LINE);
            local rotatedSecondPoint = tempPointVector.get_1(index);
            local secondPoint = pointVector.get_1(index);
            local pointOneNode = this.getPointNode_2(firstPoint, this.POINTONE);
            local pointTwoNode = this.getPointNode_2(secondPoint, this.POINTTWO);
            local rotatedPointOneNode = this.getPointNode_2(rotatedFirstPoint, this.ROTATEDPOINTONE);
            local rotatedPointTwoNode = this.getPointNode_2(rotatedSecondPoint, this.ROTATEDPOINTTWO);
            lineNode.appendChild_1(pointOneNode);
            lineNode.appendChild_1(pointTwoNode);
            lineNode.appendChild_1(rotatedPointOneNode);
            lineNode.appendChild_1(rotatedPointTwoNode);
            firstPoint = secondPoint;
            rotatedFirstPoint = rotatedSecondPoint;
            linesNode.appendChild_1(lineNode);
            index += (index != 2147483647 ? 1 : -4294967295);
        }
        return linesNode;
    }
    

    function getPointNode_2(point, pointName) {
        local document = ::WorkAreaJPanel.getDocument_0();
        local pointNode = document.createElement_1(pointName);
        local xNode = document.createElement_1(::PositionStrings.getInstance_0().X);
        local xTextNode = document.createTextNode_1(::Integer.toString_1(point.getX_0()));
        xNode.appendChild_1(xTextNode);
        local yNode = document.createElement_1(::PositionStrings.getInstance_0().Y);
        local yTextNode = document.createTextNode_1(::Integer.toString_1(point.getY_0()));
        yNode.appendChild_1(yTextNode);
        pointNode.appendChild_1(xNode);
        pointNode.appendChild_1(yNode);
        return pointNode;
    }
}


