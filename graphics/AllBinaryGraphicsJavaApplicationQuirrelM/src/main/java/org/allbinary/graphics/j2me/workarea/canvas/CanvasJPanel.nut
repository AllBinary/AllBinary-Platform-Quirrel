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
// package org.allbinary.graphics.j2me.workarea.canvas

::CanvasJPanel <- class(::JPanel) {
    static jclassname = "CanvasJPanel";
    static jpackage = "org.allbinary.graphics.j2me.workarea.canvas";
    static jinterfaces = " MouseListener MouseMotionListener KeyListener MyGraphicItemEventListener ";
    static jclinitstate = [0, "CanvasJPanel"];
    logUtil = null;
    guiLog = null;
    gameInputStrings = null;
    selectedTool = null;
    graphicItemHashMap = null;
    canvasDimension = null;
    angle = 0.0;
    canvasTreeNode = null;
    frameLabel = null;
    workAreaJTreeJPanel = null;
    grid = null;

    function initFields_CanvasJPanel() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.guiLog = ::GuiLog.getInstance_0();
        this.gameInputStrings = ::GameInputStrings.getInstance_0();
        this.selectedTool = null;
        ;
        ;
        this.angle = 0.0;
        ;
        ;
        ;
        ;
    }
    function staticGet_frame() {
        if (::CanvasJPanel.jclinitstate[0] != 3) {
            ::jclinit(::CanvasJPanel);
            if (!("CanvasJPanel.frame" in ::jstatic)) {
                ::jstatic["CanvasJPanel.frame"] <- 0;
                ::jstatic["CanvasJPanel.frame"] <- 0;
            }
        }
        return ::jstatic["CanvasJPanel.frame"];
    }
    function staticSet_frame(value) {
        if (::CanvasJPanel.jclinitstate[0] != 3) ::jclinit(::CanvasJPanel);
        ::jstatic["CanvasJPanel.frame"] <- value;
        return value;
    };
    function staticGet_gridColor() {
        if (::CanvasJPanel.jclinitstate[0] != 3) {
            ::jclinit(::CanvasJPanel);
            if (!("CanvasJPanel.gridColor" in ::jstatic)) {
                ::jstatic["CanvasJPanel.gridColor"] <- null;
                ::jstatic["CanvasJPanel.gridColor"] <- ::Color().jinit_Color_1(::jcall(::BasicColorFactory.getInstance_0().WHITE, "intValue_0"));
            }
        }
        return ::jstatic["CanvasJPanel.gridColor"];
    }
    function staticSet_gridColor(value) {
        if (::CanvasJPanel.jclinitstate[0] != 3) ::jclinit(::CanvasJPanel);
        ::jstatic["CanvasJPanel.gridColor"] <- value;
        return value;
    };
    function staticGet_backgroundColor() {
        if (::CanvasJPanel.jclinitstate[0] != 3) {
            ::jclinit(::CanvasJPanel);
            if (!("CanvasJPanel.backgroundColor" in ::jstatic)) {
                ::jstatic["CanvasJPanel.backgroundColor"] <- null;
                ::jstatic["CanvasJPanel.backgroundColor"] <- ::Color().jinit_Color_1(::jcall(::BasicColorFactory.getInstance_0().CLEAR_COLOR, "intValue_0"));
            }
        }
        return ::jstatic["CanvasJPanel.backgroundColor"];
    }
    function staticSet_backgroundColor(value) {
        if (::CanvasJPanel.jclinitstate[0] != 3) ::jclinit(::CanvasJPanel);
        ::jstatic["CanvasJPanel.backgroundColor"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::CanvasJPanel, ["frame", "gridColor", "backgroundColor"]);
    }
    

    function jinit_CanvasJPanel_4(workAreaJTreeJPanel, dimension, x, y) {
        if (::CanvasJPanel.jclinitstate[0] != 3) ::jclinit(::CanvasJPanel);
        ::JPanel.jinit_JPanel_0.call(this);
        this.initFields_CanvasJPanel();
        this.grid = ::Grid().jinit_Grid_0();
        try {
            this.workAreaJTreeJPanel = workAreaJTreeJPanel;
            this.initComponents_0();
            this.initMyComponents_0();
            this.setSize_1(dimension);
            this.setCanvasSize_2(x, y);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::LOGGING.contains_1(::LOGGING.staticGet_GRAPHICSCREATION())) {
                this.guiLog.put_4("Constructor Error", this, "contructor", e);
            }
            } else {
                throw jcaught0;
            }
        }
        return this;
    }
    

    function jinit_CanvasJPanel_3(workAreaJTreeJPanel, dimension, canvasDom) {
        if (::CanvasJPanel.jclinitstate[0] != 3) ::jclinit(::CanvasJPanel);
        ::JPanel.jinit_JPanel_0.call(this);
        this.initFields_CanvasJPanel();
        this.grid = ::Grid().jinit_Grid_1(canvasDom.getGrid_0());
        try {
            this.workAreaJTreeJPanel = workAreaJTreeJPanel;
            this.initComponents_0();
            this.initMyComponents_0();
            this.setSize_1(dimension);
            this.setCanvasSize_2(canvasDom.getDimension_0().getWidth_0(), canvasDom.getDimension_0().getHeight_0());
            this.graphicItemHashMap = canvasDom.getGraphicItemHashMap_0();
            local graphicItemArray = this.graphicItemHashMap.keySet_0().toArray_0();
            local size = graphicItemArray.len();
            for (local index = 0; (index < size); index++) {
                local graphicItemTreeNode = graphicItemArray[index];
                this.canvasTreeNode.add_1(graphicItemTreeNode);
            }
            this.repaint_0();
            this.setAngle_1(canvasDom.getAngle_0());
            this.workAreaJTreeJPanel.updateTree_0();
            this.workAreaJTreeJPanel.expand_0();
            this.workAreaJTreeJPanel.repaint_0();
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::LOGGING.contains_1(::LOGGING.staticGet_GRAPHICSCREATION())) {
                this.guiLog.put_4("Constructor Error", this, "contructor", e);
            }
            } else {
                throw jcaught1;
            }
        }
        return this;
    }
    

    function initMyComponents_0() {
        this.frameLabel = ::CanvasTreeLabel().jinit_CanvasTreeLabel_1(("FrameLabel" + ::jcall(::CanvasJPanel.staticGet_frame(), "toString_0")));
        this.canvasTreeNode = ::DefaultMutableTreeNode().jinit_DefaultMutableTreeNode_1(this.frameLabel);
        ::CanvasJPanel.staticSet_frame(::jint(::CanvasJPanel.staticGet_frame() + 1));
        this.workAreaJTreeJPanel.add_1(this.getTreeNode_0());
        this.graphicItemHashMap = ::StdUtil.getInstance_0().createHashMap_0();
        { let jso1 = this.grid; jso1.grid = ::PointFactory.getInstance_0().createXY_2(0, 0) };
        this.setCanvasDimension_1(::IntegerDimension().jinit_IntegerDimension_2(0, 0));
        this.selectedTool = null;
        this.addKeyListener_1(this);
        this.addMouseListener_1(this);
        this.addMouseMotionListener_1(this);
        ::MyGraphicItemEventService.addListener_1(this);
    }
    

    function getTreeNode_0() {
        return this.canvasTreeNode;
    }
    

    function initComponents_0() {
        this.setLayout_1(::GridLayout().jinit_GridLayout_2(1, 1));
    }
    

    function setCanvasSize_2(x, y) {
        this.grid.isGridPossible = true;
        if ((x <= 0)) {
            this.grid.isGridPossible = false;
            throw ::GraphicsException().jinit_GraphicsException_3(("X Size Error: " + ::jstr(x)), this, "setWorkAreaSize");
        }
        if ((y <= 0)) {
            this.grid.isGridPossible = false;
            throw ::GraphicsException().jinit_GraphicsException_3(("Y Size Error: " + ::jstr(y)), this, "setWorkAreaSize");
        }
        if ((x > this.getWidth_0())) {
            this.grid.isGridPossible = false;
        }
        if ((y > this.getHeight_0())) {
            this.grid.isGridPossible = false;
        }
        this.setCanvasDimension_1(::IntegerDimension().jinit_IntegerDimension_2(x, y));
        this.grid.isChanged = true;
    }
    

    function setGrid_1(point) {
        this.setGrid_2(point.getX_0(), point.getY_0());
    }
    

    function setGrid_2(xSize, ySize) {
        try {
            if (((xSize >= (this.getCanvasDimension_0().getWidth_0() / 2)) || (xSize < 1))) {
                throw ::GraphicsException().jinit_GraphicsException_3(((("X Size Error: " + ::jstr(xSize)) + " WorkArea X: ") + ::jstr(this.getCanvasDimension_0().getWidth_0())), this, "setGrid");
            }
            if (((ySize >= (this.getCanvasDimension_0().getHeight_0() / 2)) || (ySize < 1))) {
                throw ::GraphicsException().jinit_GraphicsException_3(((("Y Size Error" + ::jstr(ySize)) + " WorkArea Y: ") + ::jstr(this.getCanvasDimension_0().getHeight_0())), this, "setGrid");
            }
            { let jso1 = this.grid; jso1.grid = ::PointFactory.getInstance_0().createXY_2(xSize, ySize) };
            this.grid.isChanged = true;
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            } else {
                throw jcaught2;
            }
        }
    }
    

    function setDefaultGrid_0() {
        local xPixelsPerWorkAreaPixel = (this.getWidth_0() / this.getCanvasDimension_0().getWidth_0());
        local yPixelsPerWorkAreaPixel = (this.getHeight_0() / this.getCanvasDimension_0().getHeight_0());
        this.setGrid_2(1, 1);
        this.grid.isChanged = true;
    }
    

    function getAngle_0() {
        return this.angle;
    }
    

    function setAngle_1(angle) {
        this.angle = angle;
    }
    

    function addAngle_1(angle) {
        this.setAngle_1((this.angle + angle));
    }
    

    function explodeAll_0() {
        local newPoints = ::BasicArrayListD().jinit_BasicArrayListD_0();
        local graphicItemArray = this.getGraphicItemHashMap_0().keySet_0().toArray_0();
        local size = graphicItemArray.len();
        for (local index = 0; (index < size); index++) {
            local graphicItemNode = graphicItemArray[index];
            local graphicItem = this.getGraphicItemHashMap_0().get_1(graphicItemNode);
            if ((::jcall(graphicItem, "getName_0") == ::LinesGraphicItem.getStaticName_0())) {
                while ((graphicItem.getPointsInterface_0().getSize_0() > 2)) {
                    local newGraphicItem = ::GraphicItemFactory.getInstance_0().getInstance_1(::jcall(graphicItem, "getName_0")).getInstance_1(this);
                    local pointOne = ::GPoint.getInstance_1(graphicItem.removePoint_0());
                    local pointTwo = ::GPoint.getInstance_1(graphicItem.removePoint_0());
                    if (((pointOne != null) && (pointTwo != null))) {
                        newGraphicItem.addPoint_1(pointOne);
                        newGraphicItem.addPoint_1(pointTwo);
                    }
                    newPoints.add_1(newGraphicItem);
                }
            }
        }
        local size2 = newPoints.size_0();
        for (local index = 0; (index < size2); index++) {
            local newGraphicItem = newPoints.get_1(index);
            this.canvasTreeNode.add_1(newGraphicItem.getTreeNode_0());
            this.getGraphicItemHashMap_0().put_2(newGraphicItem.getTreeNode_0(), newGraphicItem);
        }
        this.workAreaJTreeJPanel.updateTree_0();
        this.workAreaJTreeJPanel.expand_0();
        this.workAreaJTreeJPanel.repaint_0();
    }
    

    function explode_2(howMuch, explosionType) {
        local graphicItemArray = this.getGraphicItemHashMap_0().keySet_0().toArray_0();
        local size = graphicItemArray.len();
        for (local index = 0; (index < size); index++) {
            local item = this.getGraphicItemHashMap_0().get_1(graphicItemArray[index]);
            local basicArrayList = ::VectorExplosionGenerator.getInstance_0().createList_3(item.getPointsInterface_0().getPoints_0(), howMuch, ::VectorExplosionGenerator.getInstance_0().RANDOM);
            local newPoints = ::Points().jinit_Points_0();
            newPoints.addPoints_1(basicArrayList);
            item.setPointsInterface_1(newPoints);
            local angleDelta = ::RandomRotationFactory.getInstance_0().getNextRandomAngle_1(howMuch);
            item.setAngle_1(angleDelta);
        }
        this.repaint_0();
    }
    

    function mirror_0() {
        local width = this.getCanvasDimension_0().getWidth_0();
        local graphicItemArray = this.getGraphicItemHashMap_0().keySet_0().toArray_0();
        local size = graphicItemArray.len();
        for (local index = 0; (index < size); index++) {
            local item = this.getGraphicItemHashMap_0().get_1(graphicItemArray[index]);
            local basicArrayList = ::VectorMirrorGenerator.getInstance_0().getInstance_2(item.getPointsInterface_0().getPoints_0(), width);
            local newPoints = ::Points().jinit_Points_0();
            newPoints.addPoints_1(basicArrayList);
            item.setPointsInterface_1(newPoints);
        }
        this.repaint_0();
    }
    

    function center_0() {
        ::VectorCenterGenerator().jinit_VectorCenterGenerator_0().transform_1(this.getGraphicItemHashMap_0());
        this.repaint_0();
    }
    

    function setNewTool_0() {
        try {
            ::StatusFactory.getInstance_0().setStatus_1("Tool Selected");
            this.selectedTool = ::ToolFactory.getInstance_0().getSelectedToolFactory_0().getInstance_1(this);
            local newNode = this.selectedTool.getTreeNode_0();
            this.getGraphicItemHashMap_0().put_2(newNode, this.selectedTool);
            this.canvasTreeNode.add_1(newNode);
            if ((this.getSelectedTool_0() == null)) {
                throw ::GraphicsException().jinit_GraphicsException_3("No Tool Selected", this, "setSelectedTool");
            }
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            } else {
                throw jcaught3;
            }
        }
    }
    

    function duplicateGraphicItem_1(graphicItem) {
        local graphicItemClone = graphicItem.duplicate_0();
        this.getGraphicItemHashMap_0().put_2(graphicItemClone.getTreeNode_0(), graphicItemClone);
        this.canvasTreeNode.add_1(graphicItemClone.getTreeNode_0());
    }
    

    function duplicateGraphicItemHashMap_1(hashMap) {
        local mutableTreeNodeArray = hashMap.keySet_0().toArray_0();
        local size = mutableTreeNodeArray.len();
        for (local index = 0; (index < size); index++) {
            local treeNode = mutableTreeNodeArray[index];
            local graphicItem = hashMap.get_1(treeNode);
            this.duplicateGraphicItem_1(graphicItem);
        }
    }
    

    function getGraphicItemHashMap_0() {
        return this.graphicItemHashMap;
    }
    

    function getXPixelsPerWorkAreaPixel_0() {
        local x = ((this.getGrid_0().grid.getX_0() * ((this.getWidth_0() - 10))) / this.getCanvasDimension_0().getWidth_0());
        if ((this.getGrid_0().getZoom_0() == 1)) {
            return 1;
        } else {
            return x;
        }
    }
    

    function getYPixelsPerWorkAreaPixel_0() {
        local y = ((this.getGrid_0().grid.getY_0() * ((this.getHeight_0() - 10))) / this.getCanvasDimension_0().getHeight_0());
        if ((this.getGrid_0().getZoom_0() == 1)) {
            return 1;
        } else {
            return y;
        }
    }
    

    function getSelectedTool_0() {
        return this.selectedTool;
    }
    

    function drawItems_1(graphics) {
        local angleDouble = this.angle;
        local graphicItemArray = this.getGraphicItemHashMap_0().keySet_0().toArray_0();
        local size = graphicItemArray.len();
        for (local index = 0; (index < size); index++) {
            local item = this.getGraphicItemHashMap_0().get_1(graphicItemArray[index]);
            item.paint_5(graphics, angleDouble, this.getCanvasDimension_0(), this.getXPixelsPerWorkAreaPixel_0(), this.getYPixelsPerWorkAreaPixel_0());
        }
    }
    

    function drawGrid_1(graphics) {
        local xAdjust = (((this.getWidth_0() % this.getXPixelsPerWorkAreaPixel_0())) / 2);
        local yAdjust = (((this.getHeight_0() % this.getYPixelsPerWorkAreaPixel_0())) / 2);
        local xLeft = xAdjust;
        local yUpper = yAdjust;
        local xRight = (this.getWidth_0() - xAdjust);
        local yLower = (this.getHeight_0() - yAdjust);
        graphics.setColor_1(::CanvasJPanel.staticGet_gridColor());
        for (local value = yAdjust; (value <= (this.getHeight_0() - yAdjust)); value = ::jint(value + this.getYPixelsPerWorkAreaPixel_0())) {
            graphics.drawLine_4(xLeft, value, xRight, value);
        }
        for (local value = xAdjust; (value <= (this.getWidth_0() - xAdjust)); value = ::jint(value + this.getYPixelsPerWorkAreaPixel_0())) {
            graphics.drawLine_4(value, yUpper, value, yLower);
        }
    }
    

    function paint_1(graphics) {
        try {
            if (this.getGrid_0().isChanged) {
                graphics.setColor_1(::CanvasJPanel.staticGet_backgroundColor());
                graphics.fillRect_4(0, 0, this.getWidth_0(), this.getHeight_0());
                if ((((this.getGrid_0().getZoom_0() > 2) && this.getGrid_0().isGridOn) && this.getGrid_0().isGridPossible)) {
                    this.setDefaultGrid_0();
                    this.drawGrid_1(graphics);
                }
                this.drawItems_1(graphics);
                graphics.drawString_3(::jcall(this.getAngle_0(), "toString_0"), (this.getWidth_0() - 75), (this.getHeight_0() - 15));
                this.grid.isChanged = false;
            }
        } catch (jcaught4v) {
            local jcaught4 = ::jcatch(jcaught4v);
            if (::jinstanceof(jcaught4, "Exception")) {
                local e = jcaught4;
            } else {
                throw jcaught4;
            }
        }
    }
    

    function repaint_0() {
        if ((this.grid != null)) {
            this.grid.isChanged = true;
        }
        ::JPanel.repaint_0.call(this);
    }
    

    function toDom_0() {
        return ::CanvasDom().jinit_CanvasDom_1(this).toDom_0();
    }
    

    function changed_0() {
        this.grid.isChanged = true;
    }
    

    function mouseClicked_1(mouseEvent) {
        ::StatusFactory.getInstance_0().setStatusNoLog_1((::MouseStrings.getInstance_0().MOUSE_CLICKED_LABEL + ::jstr(this.logMouseEvent_1(mouseEvent))));
        if (((this.getSelectedTool_0() != null) && this.getSelectedTool_0().isActive_0())) {
            local graphicItem = this.getSelectedTool_0();
            graphicItem.mouseClicked_3(mouseEvent, this.getXPixelsPerWorkAreaPixel_0(), this.getYPixelsPerWorkAreaPixel_0());
        } else {
            this.setNewTool_0();
            local graphicItem = this.getSelectedTool_0();
            if ((graphicItem != null)) {
                graphicItem.mouseClicked_3(mouseEvent, this.getXPixelsPerWorkAreaPixel_0(), this.getYPixelsPerWorkAreaPixel_0());
            }
        }
        this.grid.isChanged = true;
        this.repaint_0();
        this.workAreaJTreeJPanel.updateTree_0();
        this.workAreaJTreeJPanel.expand_0();
        this.workAreaJTreeJPanel.repaint_0();
    }
    

    function mouseEntered_1(mouseEvent) {
        ::StatusFactory.getInstance_0().setStatusNoLog_1(this.logMouseEvent_1(mouseEvent));
    }
    

    function mouseExited_1(mouseEvent) {
        ::StatusFactory.getInstance_0().setStatusNoLog_1(this.logMouseEvent_1(mouseEvent));
    }
    

    function mousePressed_1(mouseEvent) {
        ::StatusFactory.getInstance_0().setStatusNoLog_1((::MouseStrings.getInstance_0().MOUSE_PRESSED_LABEL + ::jstr(this.logMouseEvent_1(mouseEvent))));
        if ((this.getSelectedTool_0() != null)) {
            local graphicItem = this.getSelectedTool_0();
            graphicItem.mousePressed_3(mouseEvent, this.getXPixelsPerWorkAreaPixel_0(), this.getYPixelsPerWorkAreaPixel_0());
        }
        this.requestFocus_0();
        this.grid.isChanged = true;
        this.repaint_0();
    }
    

    function mouseReleased_1(mouseEvent) {
        ::StatusFactory.getInstance_0().setStatusNoLog_1((::MouseStrings.getInstance_0().MOUSE_RELEASED_LABEL + ::jstr(this.logMouseEvent_1(mouseEvent))));
        local graphicItem = this.getSelectedTool_0();
        if ((graphicItem != null)) {
            graphicItem.mouseReleased_3(mouseEvent, this.getXPixelsPerWorkAreaPixel_0(), this.getYPixelsPerWorkAreaPixel_0());
        }
        this.requestFocus_0();
        this.grid.isChanged = true;
        this.repaint_0();
    }
    

    function mouseDragged_1(mouseEvent) {
        ::StatusFactory.getInstance_0().setStatusNoLog_1((::MouseStrings.getInstance_0().MOUSE_DRAGGED_LABEL + ::jstr(this.logMouseEvent_1(mouseEvent))));
        local graphicItem = this.getSelectedTool_0();
        if ((graphicItem != null)) {
            graphicItem.mouseDragged_3(mouseEvent, this.getXPixelsPerWorkAreaPixel_0(), this.getYPixelsPerWorkAreaPixel_0());
        }
        this.requestFocus_0();
        this.grid.isChanged = true;
        this.repaint_0();
    }
    

    function mouseMoved_1(mouseEvent) {
        ::StatusFactory.getInstance_0().setStatusNoLog_1((::MouseStrings.getInstance_0().MOUSE_MOVED_LABEL + ::jstr(this.logMouseEvent_1(mouseEvent))));
        if (((this.getSelectedTool_0() != null) && this.getSelectedTool_0().isActive_0())) {
            local graphicItem = this.getSelectedTool_0();
            graphicItem.mouseMoved_3(mouseEvent, this.getXPixelsPerWorkAreaPixel_0(), this.getYPixelsPerWorkAreaPixel_0());
        }
        this.requestFocus_0();
        this.grid.isChanged = true;
        this.repaint_0();
    }
    

    function logMouseEvent_1(mouseEvent) {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::PositionStrings.getInstance_0().X_LABEL);
        stringBuffer.appendint_1(::jint(mouseEvent.getX_0() / this.getXPixelsPerWorkAreaPixel_0()));
        stringBuffer.append_1(::CommonSeps.getInstance_0().SPACE);
        stringBuffer.append_1(::PositionStrings.getInstance_0().Y_LABEL);
        stringBuffer.appendint_1(::jint(mouseEvent.getY_0() / this.getYPixelsPerWorkAreaPixel_0()));
        return ::jcall(stringBuffer, "toString_0");
    }
    

    function keyPressed_1(keyEvent) {
        ::StatusFactory.getInstance_0().setStatus_1("Key Pressed");
        try {
            local graphicItemArray = this.graphicItemHashMap.keySet_0().toArray_0();
            local size = graphicItemArray.len();
            for (local index = 0; (index < size); index++) {
                local graphicItemInterface = this.graphicItemHashMap.get_1(graphicItemArray[index]);
                local keyCode = keyEvent.getKeyCode_0();
                if (graphicItemInterface.isActive_0()) {
                    if ((keyCode == keyEvent.VK_UP)) {
                        graphicItemInterface.translate_2(0, ::jint(-1));
                    } else if ((keyCode == keyEvent.VK_DOWN)) {
                        graphicItemInterface.translate_2(0, 1);
                    } else if ((keyCode == keyEvent.VK_LEFT)) {
                        graphicItemInterface.translate_2(::jint(-1), 0);
                    } else if ((keyCode == keyEvent.VK_RIGHT)) {
                        graphicItemInterface.translate_2(1, 0);
                    }
                }
            }
        } catch (jcaught5v) {
            local jcaught5 = ::jcatch(jcaught5v);
            if (::jinstanceof(jcaught5, "Exception")) {
                local e = jcaught5;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.put_4(commonStrings.EXCEPTION, this, this.gameInputStrings.KEY_PRESSED, e);
            } else {
                throw jcaught5;
            }
        }
        if (((this.getSelectedTool_0() != null) && this.getSelectedTool_0().isActive_0())) {
            ::StatusFactory.getInstance_0().setStatus_1("Key Pressed for Tool");
            local graphicItem = this.getSelectedTool_0();
            graphicItem.keyPressed_1(keyEvent);
        } else {
            this.setNewTool_0();
        }
        this.grid.isChanged = true;
        this.repaint_0();
    }
    

    function keyReleased_1(keyEvent) {
    }
    

    function keyTyped_1(keyEvent) {
    }
    

    function delete_1(evt) {
        this.getGraphicItemHashMap_0().remove_1(evt.getTreeNode_0());
        this.workAreaJTreeJPanel.updateTree_0();
        this.workAreaJTreeJPanel.expand_0();
        this.workAreaJTreeJPanel.repaint_0();
    }
    

    function deselect_1(evt) {
        local graphicItemInterface = this.getGraphicItemHashMap_0().get_1(evt.getTreeNode_0());
        if ((graphicItemInterface != null)) {
            graphicItemInterface.setColor_1(::Color.staticGet_WHITE());
            graphicItemInterface.deactivate_0();
            this.workAreaJTreeJPanel.repaint_0();
        }
    }
    

    function highlight_1(evt) {
        local graphicItemInterface = this.getGraphicItemHashMap_0().get_1(evt.getTreeNode_0());
        if ((graphicItemInterface != null)) {
            graphicItemInterface.setColor_1(::Color.staticGet_YELLOW());
            graphicItemInterface.activate_0();
            this.workAreaJTreeJPanel.repaint_0();
        }
    }
    

    function duplicate_0() {
        local newCanvasJPanel = ::CanvasJPanel().jinit_CanvasJPanel_4(this.workAreaJTreeJPanel, this.getSize_0(), this.getCanvasDimension_0().getWidth_0(), this.getCanvasDimension_0().getHeight_0());
        newCanvasJPanel.setGrid_1(this.getGrid_0().getGrid_0());
        newCanvasJPanel.setAngle_1(this.getAngle_0());
        newCanvasJPanel.duplicateGraphicItemHashMap_1(this.getGraphicItemHashMap_0());
        this.workAreaJTreeJPanel.updateTree_0();
        this.workAreaJTreeJPanel.expand_0();
        this.workAreaJTreeJPanel.repaint_0();
        return newCanvasJPanel;
    }
    

    function duplicate_1(event) {
        local treeNode = event.getTreeNode_0();
        local graphicItem = this.getGraphicItemHashMap_0().get_1(treeNode);
        if ((graphicItem != null)) {
            this.duplicateGraphicItem_1(graphicItem);
            this.workAreaJTreeJPanel.updateTree_0();
            this.workAreaJTreeJPanel.expand_0();
            this.workAreaJTreeJPanel.repaint_0();
        }
    }
    

    function rotate_1(event) {
        local treeNode = event.getTreeNode_0();
        local graphicItem = this.getGraphicItemHashMap_0().get_1(treeNode);
        if ((graphicItem != null)) {
            graphicItem.addAngle_1(event.getAngle_0());
        }
    }
    

    function getCanvasDimension_0() {
        return this.canvasDimension;
    }
    

    function setCanvasDimension_1(canvasDimension) {
        this.canvasDimension = canvasDimension;
    }
    

    function getGrid_0() {
        return this.grid;
    }
}


