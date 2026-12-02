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

::LinesGraphicItem <- class(::JObject) {
    static jclassname = "LinesGraphicItem";
    static jpackage = "org.allbinary.graphics.j2me.workarea.tools";
    static jinterfaces = " GraphicItemInterface ";
    logUtil = null;
    commonStrings = null;
    gameInputStrings = null;
    treeNode = null;
    pointTreeNodeVector = null;
    currentMousePoint = null;
    fulcrumPoint = null;
    active = false;
    theta = 0.0;
    color = null;
    points = null;

    function initFields_LinesGraphicItem() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.gameInputStrings = ::GameInputStrings.getInstance_0();
        this.treeNode = null;
        this.pointTreeNodeVector = null;
        this.currentMousePoint = null;
        this.fulcrumPoint = null;
        this.active = false;
        this.theta = 0.0;
        this.color = ::Color().jinit_Color_1(::jcall(::BasicColorFactory.getInstance_0().WHITE, "intValue_0"));
        ;
    }
    function staticGet_RECT() {
        if (!("LinesGraphicItem.RECT" in ::jstatic)) {
            ::jstatic["LinesGraphicItem.RECT"] <- null;
            ::jstatic["LinesGraphicItem.RECT"] <- "rect";
        }
        return ::jstatic["LinesGraphicItem.RECT"];
    }
    function staticSet_RECT(value) {
        ::jstatic["LinesGraphicItem.RECT"] <- value;
        return value;
    };
    function staticGet_ARC() {
        if (!("LinesGraphicItem.ARC" in ::jstatic)) {
            ::jstatic["LinesGraphicItem.ARC"] <- null;
            ::jstatic["LinesGraphicItem.ARC"] <- "arc";
        }
        return ::jstatic["LinesGraphicItem.ARC"];
    }
    function staticSet_ARC(value) {
        ::jstatic["LinesGraphicItem.ARC"] <- value;
        return value;
    };
    function staticGet_STRING() {
        if (!("LinesGraphicItem.STRING" in ::jstatic)) {
            ::jstatic["LinesGraphicItem.STRING"] <- null;
            ::jstatic["LinesGraphicItem.STRING"] <- "string";
        }
        return ::jstatic["LinesGraphicItem.STRING"];
    }
    function staticSet_STRING(value) {
        ::jstatic["LinesGraphicItem.STRING"] <- value;
        return value;
    };
    function staticGet_CHAR() {
        if (!("LinesGraphicItem.CHAR" in ::jstatic)) {
            ::jstatic["LinesGraphicItem.CHAR"] <- null;
            ::jstatic["LinesGraphicItem.CHAR"] <- "char";
        }
        return ::jstatic["LinesGraphicItem.CHAR"];
    }
    function staticSet_CHAR(value) {
        ::jstatic["LinesGraphicItem.CHAR"] <- value;
        return value;
    };
    function staticGet_IMAGE() {
        if (!("LinesGraphicItem.IMAGE" in ::jstatic)) {
            ::jstatic["LinesGraphicItem.IMAGE"] <- null;
            ::jstatic["LinesGraphicItem.IMAGE"] <- "image";
        }
        return ::jstatic["LinesGraphicItem.IMAGE"];
    }
    function staticSet_IMAGE(value) {
        ::jstatic["LinesGraphicItem.IMAGE"] <- value;
        return value;
    };
    function staticGet_item() {
        if (!("LinesGraphicItem.item" in ::jstatic)) {
            ::jstatic["LinesGraphicItem.item"] <- 0;
            ::jstatic["LinesGraphicItem.item"] <- 0;
        }
        return ::jstatic["LinesGraphicItem.item"];
    }
    function staticSet_item(value) {
        ::jstatic["LinesGraphicItem.item"] <- value;
        return value;
    };
    function staticGet_NAME() {
        if (!("LinesGraphicItem.NAME" in ::jstatic)) {
            ::jstatic["LinesGraphicItem.NAME"] <- null;
            ::jstatic["LinesGraphicItem.NAME"] <- "Line Tool";
        }
        return ::jstatic["LinesGraphicItem.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["LinesGraphicItem.NAME"] <- value;
        return value;
    };
    

    function jinit_LinesGraphicItem_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LinesGraphicItem();
        this.points = ::Points().jinit_Points_0();
        try {
            this.init_0();
            this.active = true;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught0;
            }
        }
        return this;
    }
    

    function jinit_LinesGraphicItem_1(linesNode) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_LinesGraphicItem();
        this.points = ::Points().jinit_Points_0();
        this.init_0();
        this.active = false;
        local lineNodes = ::DomHelper.getInstance_0().getWithoutTextNodes_1(linesNode.getChildNodes_0());
        local numberOfLines = lineNodes.size_0();
        for (local index = 0; (index < numberOfLines); index++) {
            local lineNode = lineNodes.get_1(index);
            local pointNodes = ::DomHelper.getInstance_0().getWithoutTextNodes_1(lineNode.getChildNodes_0());
            local pointOneNode = ::DomHelper.getInstance_0().searchNodeList_2(::PointsDomUtil.getInstance_0().POINTONE, pointNodes);
            this.addPoint_1(pointOneNode.getChildNodes_0());
            if ((index == ::jint(numberOfLines - 1))) {
                local pointTwoNode = ::DomHelper.getInstance_0().searchNodeList_2(::PointsDomUtil.getInstance_0().POINTTWO, pointNodes);
                this.addPoint_1(pointTwoNode.getChildNodes_0());
            }
        }
        if ((numberOfLines == 0)) {
            throw ::Exception().jinit_Exception_1("Lines node does not contain a line");
        }
        return this;
    }
    

    function init_0() {
        this.treeNode = ::DefaultMutableTreeNode().jinit_DefaultMutableTreeNode_1((::PointsDomUtil.getInstance_0().LINES + ::jstr(::LinesGraphicItem.staticGet_item())));
        ::LinesGraphicItem.staticSet_item(::jint(::LinesGraphicItem.staticGet_item() + 1));
        this.points.init_0();
        this.pointTreeNodeVector = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.fulcrumPoint = ::PointFactory.getInstance_0().createXY_2(0, 0);
    }
    

    function translate_2(x, y) {
        ::StatusFactory.getInstance_0().setStatus_1(("Translating: " + ::jstr(this.points.getPoints_0())));
        local basicGraphicsPipeline = ::BasicGraphicsPipeline().jinit_BasicGraphicsPipeline_1(this.points.getPoints_0());
        basicGraphicsPipeline.translate_2(x, y);
        this.points = ::Points().jinit_Points_0();
        this.points.addPoints_1(basicGraphicsPipeline.getMatrix_0());
    }
    

    function setRotate_1(theta) {
        while ((theta > (2.0 * ::Math.staticGet_PI()))) {
            theta = (theta - (2.0 * ::Math.staticGet_PI()));
        }
        while ((theta < 0.0)) {
            theta = (theta + (2.0 * ::Math.staticGet_PI()));
        }
        this.theta = theta;
    }
    

    function addRotate_1(theta) {
        this.setRotate_1((this.theta + theta));
    }
    

    function setAngle_1(angle) {
        this.setRotate_1(::Math.toRadians_1(angle));
    }
    

    function addAngle_1(angle) {
        this.setRotate_1((this.theta + ::Math.toRadians_1(angle)));
    }
    

    function getTreeNode_0() {
        return this.treeNode;
    }
    

    function getName_0() {
        return ::LinesGraphicItem.staticGet_NAME();
    }
    

    function getStaticName_0() {
        return ::LinesGraphicItem.staticGet_NAME();
    }
    

    // jquirrel overload: NodeList
    function addPoint_1_jo1(pointNodes) {
        local list = ::DomHelper.getInstance_0().getWithoutTextNodes_1(pointNodes);
        local xNode = ::DomHelper.getInstance_0().searchNodeList_2(::PositionStrings.getInstance_0().X, list);
        local xTextNode = xNode.getFirstChild_0();
        local xInteger = xTextNode.getNodeValue_0();
        local yNode = ::DomHelper.getInstance_0().searchNodeList_2(::PositionStrings.getInstance_0().Y, list);
        local yTextNode = yNode.getFirstChild_0();
        local yInteger = yTextNode.getNodeValue_0();
        local point = ::PointFactory.getInstance_0().createXY_2(::jcall(xInteger, "intValue_0"), ::jcall(yInteger, "intValue_0"));
        this.addPoint_1(point);
    }
    

    // jquirrel overload: GPoint
    function addPoint_1_jo2(point) {
        this.points.getPoints_0().add_1(point);
        this.logUtil.putF_3(::jcall(point, "toString_0"), this, "addPoint");
        this.pointTreeNodeVector.add_1(::DefaultMutableTreeNode().jinit_DefaultMutableTreeNode_1(::jcall(point, "toString_0")));
        this.treeNode.add_1(this.pointTreeNodeVector.get_1(::jint(this.pointTreeNodeVector.size_0() - 1)));
    }

    // Quirrel: Java overloads of addPoint_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function addPoint_1(jarg0) {
        if (::jquirreloverload([jarg0], "NodeList")) return this.addPoint_1_jo1(jarg0);
        return this.addPoint_1_jo2(jarg0);
    }
    

    function removePoint_0() {
        local point = null;
        if ((this.points.getSize_0() > 0)) {
            local lastPoint = ::jint(this.points.getSize_0() - 1);
            point = this.points.getPoints_0().removeAt_1(lastPoint);
            local index = ::jint(this.pointTreeNodeVector.size_0() - 1);
            if ((index > 0)) {
                this.treeNode.remove_1(this.pointTreeNodeVector.get_1(index));
                this.pointTreeNodeVector.remove_1(index);
            }
        }
        return point;
    }
    

    function isActive_0() {
        return this.active;
    }
    

    function deactivate_0() {
        this.active = false;
    }
    

    function activate_0() {
        this.active = true;
    }
    

    function duplicatePoints_1(list) {
        local size = list.size_0();
        for (local index = 0; (index < size); index++) {
            local point = list.get_1(index);
            if ((point != null)) {
                this.points.getPoints_0().add_1(::PointFactory.getInstance_0().createXY_2(point.getX_0(), point.getY_0()));
                this.pointTreeNodeVector.add_1(::DefaultMutableTreeNode().jinit_DefaultMutableTreeNode_1(::jcall(point, "toString_0")));
                this.treeNode.add_1(this.pointTreeNodeVector.get_1(::jint(this.pointTreeNodeVector.size_0() - 1)));
            }
        }
    }
    

    function duplicate_0() {
        local linesGraphicItem = ::LinesGraphicItem().jinit_LinesGraphicItem_0();
        linesGraphicItem.duplicatePoints_1(this.points.getPoints_0());
        linesGraphicItem.deactivate_0();
        return linesGraphicItem;
    }
    

    function getAngle_0() {
        return ::Math.toDegrees_1(this.theta);
    }
    

    function setFulcrumPoint_1(point) {
        this.fulcrumPoint = point;
    }
    

    function paint_5(g, canvasAngle, dimension, x, y) {
        try {
            local graphics = g;
            graphics.setColor_1(this.getColor_0());
            graphics.setStroke_1(::BasicStroke().jinit_BasicStroke_1(x));
            if ((this.isActive_0() && (this.currentMousePoint != null))) {
                this.points.getPoints_0().add_1(this.currentMousePoint);
            }
            local tempPointVector = ::PointsUtil.getInstance_0().doTransforms_3(this.points.getPoints_0(), canvasAngle, ::PointFactory.getInstance_0().createXY_2(dimension.getWidth_0(), dimension.getHeight_0()));
            if ((this.isActive_0() && (this.currentMousePoint != null))) {
                this.currentMousePoint = this.points.getPoints_0().removeAt_1(::jint(this.points.getSize_0() - 1));
            }
            local size = tempPointVector.size_0();
            local firstPoint = null;
            if ((size > 0)) {
                firstPoint = tempPointVector.get_1(0);
            }
            for (local index = 1; (index < size); index++) {
                local secondPoint = tempPointVector.get_1(index);
                graphics.drawLine_4(::jint((::jint(firstPoint.getX_0() * x)) - (::jint(x / 4))), ::jint((::jint(firstPoint.getY_0() * y)) - (::jint(y / 4))), ::jint((::jint(secondPoint.getX_0() * x)) - (::jint(x / 4))), ::jint((::jint(secondPoint.getY_0() * y)) - (::jint(y / 4))));
                firstPoint = secondPoint;
            }
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "mouseMoved", e);
            } else {
                throw jcaught1;
            }
        }
    }
    

    function toDom_1(canvasDom) {
        return ::PointsDomUtil.getInstance_0().toDom_2(canvasDom, this.points.getPoints_0());
    }
    

    function isValid_0() {
        return this.points.isValid_0();
    }
    

    function getPointsInterface_0() {
        return this.points;
    }
    

    function setPointsInterface_1(points) {
        this.points = points;
    }
    

    function getColor_0() {
        return this.color;
    }
    

    function setColor_1(color) {
        this.color = color;
    }
    

    function mouseClicked_3(mouseEvent, x, y) {
        try {
            local mousePoint = ::PointFactory.getInstance_0().createXY_2(mouseEvent.getPoint_0().x, mouseEvent.getPoint_0().y);
            if ((((mouseEvent.getModifiers_0() & mouseEvent.BUTTON1_MASK)) == mouseEvent.BUTTON1_MASK)) {
                local point = ::PointFactory.getInstance_0().createXY_2(::jint(mousePoint.getX_0() / x), ::jint(mousePoint.getY_0() / y));
                ::StatusFactory.getInstance_0().setStatus_1(("Line Point Added: " + ::jcall(point, "toString_0")));
                this.addPoint_1(point);
            } else if ((((mouseEvent.getModifiers_0() & mouseEvent.BUTTON3_MASK)) == mouseEvent.BUTTON3_MASK)) {
                ::StatusFactory.getInstance_0().setStatus_1("Line Point Removed");
                this.removePoint_0();
            }
            this.currentMousePoint = mousePoint;
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "mouseMoved", e);
            } else {
                throw jcaught2;
            }
        }
    }
    

    function mouseEntered_1(mouseEvent) {
    }
    

    function mouseExited_1(mouseEvent) {
    }
    

    function mousePressed_3(mouseEvent, xPixelsPerCell, yPixelsPerCell) {
    }
    

    function mouseReleased_3(mouseEvent, xPixelsPerCell, yPixelsPerCell) {
    }
    

    function mouseDragged_3(mouseEvent, xPixelsPerCell, yPixelsPerCell) {
    }
    

    function mouseMoved_3(mouseEvent, x, y) {
        try {
            local mousePoint = ::PointFactory.getInstance_0().createXY_2(mouseEvent.getPoint_0().x, mouseEvent.getPoint_0().y);
            local point = ::PointFactory.getInstance_0().createXY_2(::jint(mousePoint.getX_0() / x), ::jint(mousePoint.getY_0() / y));
            this.currentMousePoint = point;
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "mouseMoved", e);
            } else {
                throw jcaught3;
            }
        }
    }
    

    function keyPressed_1(keyEvent) {
        try {
            local keyCode = keyEvent.getKeyCode_0();
            if ((keyCode == keyEvent.VK_ESCAPE)) {
                ::StatusFactory.getInstance_0().setStatus_1("Deactivated");
                this.deactivate_0();
            } else if ((keyCode == keyEvent.VK_UP)) {
                this.translate_2(0, ::jint(-1));
            } else if ((keyCode == keyEvent.VK_DOWN)) {
                this.translate_2(0, 1);
            } else if ((keyCode == keyEvent.VK_LEFT)) {
                this.translate_2(::jint(-1), 0);
            } else if ((keyCode == keyEvent.VK_RIGHT)) {
                this.translate_2(1, 0);
            }
        } catch (jcaught4v) {
            local jcaught4 = ::jcatch(jcaught4v);
            if (::jinstanceof(jcaught4, "Exception")) {
                local e = jcaught4;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.gameInputStrings.KEY_PRESSED, e);
            } else {
                throw jcaught4;
            }
        }
    }
    

    function keyReleased_1(keyEvent) {
    }
    

    function keyTyped_1(keyEvent) {
    }
}


