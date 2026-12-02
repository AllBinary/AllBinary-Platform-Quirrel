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

::SelectionTool <- class(::JObject) {
    static jclassname = "SelectionTool";
    static jpackage = "org.allbinary.graphics.j2me.workarea.tools";
    static jinterfaces = " GraphicItemInterface ";
    logUtil = null;
    commonStrings = null;
    canvasJPanel = null;
    active = false;
    controlIdDown = false;
    rectColor = null;
    startPoint = null;
    endPoint = null;

    function initFields_SelectionTool() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
        this.active = true;
        this.controlIdDown = false;
        this.rectColor = ::Color().jinit_Color_1(::jcall(::BasicColorFactory.getInstance_0().RED, "intValue_0"));
        this.startPoint = ::PointFactory.getInstance_0().ZERO_ZERO;
        this.endPoint = this.startPoint;
    }
    function staticGet_NAME() {
        if (!("SelectionTool.NAME" in ::jstatic)) {
            ::jstatic["SelectionTool.NAME"] <- null;
            ::jstatic["SelectionTool.NAME"] <- "Selection Tool";
        }
        return ::jstatic["SelectionTool.NAME"];
    }
    function staticSet_NAME(value) {
        ::jstatic["SelectionTool.NAME"] <- value;
        return value;
    };
    

    function jinit_SelectionTool_1(canvasJPanel) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_SelectionTool();
        this.canvasJPanel = canvasJPanel;
        return this;
    }
    

    function setColor_1(color) {
    }
    

    function getTreeNode_0() {
        return null;
    }
    

    function getPointsInterface_0() {
        return null;
    }
    

    function setPointsInterface_1(points) {
    }
    

    function isValid_0() {
        return true;
    }
    

    function isActive_0() {
        return this.active;
    }
    

    function deactivate_0() {
    }
    

    function activate_0() {
    }
    

    function setFulcrumPoint_1(point) {
    }
    

    function translate_2(x, y) {
    }
    

    function setRotate_1(theta) {
    }
    

    function addRotate_1(theta) {
    }
    

    function setAngle_1(angle) {
    }
    

    function addAngle_1(angle) {
    }
    

    function getAngle_0() {
        return 0.0;
    }
    

    function makeSelection_0() {
        local xRect = this.getXRect_0();
        local xRect2 = (::Math.abs_1(::jint(this.endPoint.getX_0() - this.startPoint.getX_0())) + xRect);
        local yRect = this.getYRect_0();
        local yRect2 = (::Math.abs_1(::jint(this.endPoint.getY_0() - this.startPoint.getY_0())) + yRect);
        local hashMap = this.canvasJPanel.getGraphicItemHashMap_0();
        local graphicItemArray = hashMap.keySet_0().toArray_0();
        local size = graphicItemArray.len();
        for (local index = 0; (index < size); index++) {
            local item = hashMap.get_1(graphicItemArray[index]);
            if ((::jcall(item, "getName_0") == ::LinesGraphicItem.getStaticName_0())) {
                if (::RectangleCollisionPointUtil.allPointsInsideCell_7(xRect, yRect, xRect2, yRect2, item.getPointsInterface_0().getPoints_0(), this.canvasJPanel.getXPixelsPerWorkAreaPixel_0(), this.canvasJPanel.getYPixelsPerWorkAreaPixel_0())) {
                    item.setColor_1(::Color.staticGet_YELLOW());
                    item.activate_0();
                } else if (!this.controlIdDown) {
                    item.setColor_1(::Color.staticGet_WHITE());
                    item.deactivate_0();
                }
            }
        }
    }
    

    function getXRect_0() {
        local xDiff = ::jint(this.endPoint.getX_0() - this.startPoint.getX_0());
        local xRect = this.startPoint.getX_0();
        if ((xDiff < 0)) {
            xRect = this.endPoint.getX_0();
        }
        return xRect;
    }
    

    function getYRect_0() {
        local yDiff = ::jint(this.endPoint.getY_0() - this.startPoint.getY_0());
        local yRect = this.startPoint.getY_0();
        if ((yDiff < 0)) {
            yRect = this.endPoint.getY_0();
        }
        return yRect;
    }
    

    function paint_5(g, canvasAngle, dimension, x, y) {
        g.setColor_1(this.rectColor);
        local xRect = this.getXRect_0();
        local width = ::Math.abs_1(::jint(this.endPoint.getX_0() - this.startPoint.getX_0()));
        local yRect = this.getYRect_0();
        local height = ::Math.abs_1(::jint(this.endPoint.getY_0() - this.startPoint.getY_0()));
        g.drawRect_4(xRect, yRect, width, height);
    }
    

    function toDom_1(canvasDom) {
        return null;
    }
    

    function removePoint_0() {
        return null;
    }
    

    function addPoint_1(point) {
    }
    

    function getName_0() {
        return ::SelectionTool.staticGet_NAME();
    }
    

    function getStaticName_0() {
        return ::SelectionTool.staticGet_NAME();
    }
    

    function mouseClicked_3(mouseEvent, xPixelsPerCell, yPixelsPerCell) {
    }
    

    function mouseMoved_3(mouseEvent, xPixelsPerCell, yPixelsPerCell) {
    }
    

    function mouseEntered_1(mouseEvent) {
    }
    

    function mouseExited_1(mouseEvent) {
    }
    

    function mousePressed_3(mouseEvent, xPixelsPerCell, yPixelsPerCell) {
        this.logUtil.putF_3(this.commonStrings.START, this, ::MouseStrings.getInstance_0().MOUSE_PRESSED);
        this.startPoint = ::PointFactory.getInstance_0().createXY_2(mouseEvent.getX_0(), mouseEvent.getY_0());
        this.endPoint = this.startPoint;
    }
    

    function mouseReleased_3(mouseEvent, xPixelsPerCell, yPixelsPerCell) {
        this.logUtil.putF_3(this.commonStrings.START, this, ::MouseStrings.getInstance_0().MOUSE_RELEASED);
        this.endPoint = ::PointFactory.getInstance_0().createXY_2(mouseEvent.getX_0(), mouseEvent.getY_0());
        this.active = false;
        this.makeSelection_0();
    }
    

    function mouseDragged_3(mouseEvent, xPixelsPerCell, yPixelsPerCell) {
        this.endPoint = ::PointFactory.getInstance_0().createXY_2(mouseEvent.getX_0(), mouseEvent.getY_0());
    }
    

    function keyPressed_1(keyEvent) {
        if ((keyEvent.getKeyCode_0() == keyEvent.VK_CONTROL)) {
            this.controlIdDown = true;
        }
    }
    

    function keyReleased_1(keyEvent) {
        if ((keyEvent.getKeyCode_0() == keyEvent.VK_CONTROL)) {
            this.controlIdDown = false;
        }
    }
    

    function keyTyped_1(keyEvent) {
    }
    

    function duplicate_0() {
        return null;
    }
}


