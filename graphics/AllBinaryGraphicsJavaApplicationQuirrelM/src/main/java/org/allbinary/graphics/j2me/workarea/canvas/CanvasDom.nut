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

::CanvasDom <- class(::JObject) {
    static jclassname = "CanvasDom";
    static jpackage = "org.allbinary.graphics.j2me.workarea.canvas";
    static jinterfaces = " ";
    graphicsStrings = null;
    graphicItemHashMap = null;
    angle = 0.0;
    dimension = null;
    grid = null;

    function initFields_CanvasDom() {
        this.graphicsStrings = ::GraphicsStrings.getInstance_0();
        ;
        ;
        ;
        ;
    }
    function staticGet_FRAME() {
        if (!("CanvasDom.FRAME" in ::jstatic)) {
            ::jstatic["CanvasDom.FRAME"] <- null;
            ::jstatic["CanvasDom.FRAME"] <- "frame";
        }
        return ::jstatic["CanvasDom.FRAME"];
    }
    function staticSet_FRAME(value) {
        ::jstatic["CanvasDom.FRAME"] <- value;
        return value;
    };
    function staticGet_ROTATE() {
        if (!("CanvasDom.ROTATE" in ::jstatic)) {
            ::jstatic["CanvasDom.ROTATE"] <- null;
            ::jstatic["CanvasDom.ROTATE"] <- "rotate";
        }
        return ::jstatic["CanvasDom.ROTATE"];
    }
    function staticSet_ROTATE(value) {
        ::jstatic["CanvasDom.ROTATE"] <- value;
        return value;
    };
    function staticGet_SIZE() {
        if (!("CanvasDom.SIZE" in ::jstatic)) {
            ::jstatic["CanvasDom.SIZE"] <- null;
            ::jstatic["CanvasDom.SIZE"] <- "size";
        }
        return ::jstatic["CanvasDom.SIZE"];
    }
    function staticSet_SIZE(value) {
        ::jstatic["CanvasDom.SIZE"] <- value;
        return value;
    };
    function staticGet_X() {
        if (!("CanvasDom.X" in ::jstatic)) {
            ::jstatic["CanvasDom.X"] <- null;
            ::jstatic["CanvasDom.X"] <- "X";
        }
        return ::jstatic["CanvasDom.X"];
    }
    function staticSet_X(value) {
        ::jstatic["CanvasDom.X"] <- value;
        return value;
    };
    function staticGet_Y() {
        if (!("CanvasDom.Y" in ::jstatic)) {
            ::jstatic["CanvasDom.Y"] <- null;
            ::jstatic["CanvasDom.Y"] <- "Y";
        }
        return ::jstatic["CanvasDom.Y"];
    }
    function staticSet_Y(value) {
        ::jstatic["CanvasDom.Y"] <- value;
        return value;
    };
    function staticGet_ZOOM() {
        if (!("CanvasDom.ZOOM" in ::jstatic)) {
            ::jstatic["CanvasDom.ZOOM"] <- null;
            ::jstatic["CanvasDom.ZOOM"] <- "zoom";
        }
        return ::jstatic["CanvasDom.ZOOM"];
    }
    function staticSet_ZOOM(value) {
        ::jstatic["CanvasDom.ZOOM"] <- value;
        return value;
    };
    function staticGet_GRID() {
        if (!("CanvasDom.GRID" in ::jstatic)) {
            ::jstatic["CanvasDom.GRID"] <- null;
            ::jstatic["CanvasDom.GRID"] <- "grid";
        }
        return ::jstatic["CanvasDom.GRID"];
    }
    function staticSet_GRID(value) {
        ::jstatic["CanvasDom.GRID"] <- value;
        return value;
    };
    function staticGet_ENABLED() {
        if (!("CanvasDom.ENABLED" in ::jstatic)) {
            ::jstatic["CanvasDom.ENABLED"] <- null;
            ::jstatic["CanvasDom.ENABLED"] <- "enabled";
        }
        return ::jstatic["CanvasDom.ENABLED"];
    }
    function staticSet_ENABLED(value) {
        ::jstatic["CanvasDom.ENABLED"] <- value;
        return value;
    };
    function staticGet_POSSIBLE() {
        if (!("CanvasDom.POSSIBLE" in ::jstatic)) {
            ::jstatic["CanvasDom.POSSIBLE"] <- null;
            ::jstatic["CanvasDom.POSSIBLE"] <- "possible";
        }
        return ::jstatic["CanvasDom.POSSIBLE"];
    }
    function staticSet_POSSIBLE(value) {
        ::jstatic["CanvasDom.POSSIBLE"] <- value;
        return value;
    };
    function staticGet_GRAPHICITEMS() {
        if (!("CanvasDom.GRAPHICITEMS" in ::jstatic)) {
            ::jstatic["CanvasDom.GRAPHICITEMS"] <- null;
            ::jstatic["CanvasDom.GRAPHICITEMS"] <- "graphicItems";
        }
        return ::jstatic["CanvasDom.GRAPHICITEMS"];
    }
    function staticSet_GRAPHICITEMS(value) {
        ::jstatic["CanvasDom.GRAPHICITEMS"] <- value;
        return value;
    };
    function staticGet_REAL_SIZE() {
        if (!("CanvasDom.REAL_SIZE" in ::jstatic)) {
            ::jstatic["CanvasDom.REAL_SIZE"] <- null;
            ::jstatic["CanvasDom.REAL_SIZE"] <- "realSize";
        }
        return ::jstatic["CanvasDom.REAL_SIZE"];
    }
    function staticSet_REAL_SIZE(value) {
        ::jstatic["CanvasDom.REAL_SIZE"] <- value;
        return value;
    };
    

    // jquirrel overload: Node
    function jinit_CanvasDom_1_jo1(canvasNode) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CanvasDom();
        this.grid = ::Grid().jinit_Grid_0();
        { let jso1 = this.grid; jso1.grid = ::PointFactory.getInstance_0().createXY_2(0, 0) };
        this.dimension = ::IntegerDimension().jinit_IntegerDimension_2(0, 0);
        local name = canvasNode.getNodeName_0();
        if ((::jcall(name, "compareTo_1", ::CanvasDom.staticGet_FRAME()) == 0)) {
            this.graphicItemHashMap = ::StdUtil.getInstance_0().createHashMap_0();
            local angleNode = ::DomHelper.getInstance_0().searchNodeList_2(::CanvasDom.staticGet_ROTATE(), canvasNode.getChildNodes_0());
            local angleTextNode = angleNode.getFirstChild_0();
            local angle = ::jcall(angleTextNode.getNodeValue_0(), "doubleValue_0");
            this.setAngle_1(angle);
            local sizeNode = ::DomHelper.getInstance_0().searchNodeList_2(::CanvasDom.staticGet_SIZE(), canvasNode.getChildNodes_0());
            local xNode = ::DomHelper.getInstance_0().searchNodeList_2(::CanvasDom.staticGet_X(), sizeNode.getChildNodes_0());
            local xTextNode = xNode.getFirstChild_0();
            local x = ::jcall(xTextNode.getNodeValue_0(), "intValue_0");
            local yNode = ::DomHelper.getInstance_0().searchNodeList_2(::CanvasDom.staticGet_Y(), sizeNode.getChildNodes_0());
            local yTextNode = yNode.getFirstChild_0();
            local y = ::jcall(yTextNode.getNodeValue_0(), "intValue_0");
            this.setWorkArea_2(x, y);
            local zoomNode = ::DomHelper.getInstance_0().searchNodeList_2(::CanvasDom.staticGet_ZOOM(), canvasNode.getChildNodes_0());
            local zoomTextNode = zoomNode.getFirstChild_0();
            this.grid.setZoom_1(::jcall(zoomTextNode.getNodeValue_0(), "intValue_0"));
            local gridNode = ::DomHelper.getInstance_0().searchNodeList_2(::CanvasDom.staticGet_GRID(), canvasNode.getChildNodes_0());
            local gridSizeNode = ::DomHelper.getInstance_0().searchNodeList_2(::CanvasDom.staticGet_SIZE(), gridNode.getChildNodes_0());
            local gridXNode = ::DomHelper.getInstance_0().searchNodeList_2(::CanvasDom.staticGet_X(), gridSizeNode.getChildNodes_0());
            local gridXTextNode = gridXNode.getFirstChild_0();
            local gridX = ::jcall(gridXTextNode.getNodeValue_0(), "intValue_0");
            local gridYNode = ::DomHelper.getInstance_0().searchNodeList_2(::CanvasDom.staticGet_Y(), gridSizeNode.getChildNodes_0());
            local gridYTextNode = gridYNode.getFirstChild_0();
            local gridY = ::jcall(gridYTextNode.getNodeValue_0(), "intValue_0");
            this.setGrid_2(gridX, gridY);
            local enableNode = ::DomHelper.getInstance_0().searchNodeList_2(::CanvasDom.staticGet_ENABLED(), gridNode.getChildNodes_0());
            local enableTextNode = enableNode.getFirstChild_0();
            this.grid.showGrid_1(::jcall(enableTextNode.getNodeValue_0(), "booleanValue_0"));
            local possibleNode = ::DomHelper.getInstance_0().searchNodeList_2(::CanvasDom.staticGet_POSSIBLE(), gridNode.getChildNodes_0());
            local possibleTextNode = possibleNode.getFirstChild_0();
            { let jso1 = this.grid; jso1.isGridPossible = ::jcall(possibleTextNode.getNodeValue_0(), "booleanValue_0") };
            local graphicItemNodeList = ::DomHelper.getInstance_0().getChildrenWithoutTextNodes_2(::CanvasDom.staticGet_GRAPHICITEMS(), canvasNode.getChildNodes_0());
            if ((graphicItemNodeList != null)) {
                this.graphicItemHashMap = ::GraphicItemFactory.getInstance_0().getInstance_1(graphicItemNodeList);
            }
        } else {
            throw ::Exception().jinit_Exception_1(("Frame Element Not Found but Found: " + name));
        }
        return this;
    }
    

    // jquirrel overload: CanvasJPanel
    function jinit_CanvasDom_1_jo2(canvasJPanel) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CanvasDom();
        this.angle = canvasJPanel.getAngle_0();
        this.graphicItemHashMap = canvasJPanel.getGraphicItemHashMap_0();
        this.dimension = canvasJPanel.getCanvasDimension_0();
        this.grid = ::Grid().jinit_Grid_1(canvasJPanel.getGrid_0());
        this.angle = canvasJPanel.getAngle_0();
        return this;
    }

    // Quirrel: Java overloads of jinit_CanvasDom_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function jinit_CanvasDom_1(jarg0) {
        if (::jquirreloverload([jarg0], "Node")) return this.jinit_CanvasDom_1_jo1(jarg0);
        return this.jinit_CanvasDom_1_jo2(jarg0);
    }
    

    function getAngle_0() {
        return this.angle;
    }
    

    function getGraphicItemHashMap_0() {
        return this.graphicItemHashMap;
    }
    

    function setAngle_1(angle) {
        this.angle = angle;
    }
    

    function setWorkArea_2(x, y) {
        this.setDimension_1(::IntegerDimension().jinit_IntegerDimension_2(x, y));
    }
    

    function setGrid_2(gridX, gridY) {
        { let jso1 = this.grid; jso1.grid = ::PointFactory.getInstance_0().createXY_2(gridX, gridY) };
    }
    

    function getPointNode_2(point, pointName) {
        local document = ::WorkAreaJPanel.getDocument_0();
        local pointNode = document.createElement_1(pointName);
        local xNode = document.createElement_1(::CanvasDom.staticGet_X());
        local xTextNode = document.createTextNode_1(::Integer.toString_1(point.getX_0()));
        xNode.appendChild_1(xTextNode);
        local yNode = document.createElement_1(::CanvasDom.staticGet_Y());
        local yTextNode = document.createTextNode_1(::Integer.toString_1(point.getY_0()));
        yNode.appendChild_1(yTextNode);
        pointNode.appendChild_1(xNode);
        pointNode.appendChild_1(yNode);
        return pointNode;
    }
    

    function toDom_0() {
        local document = ::WorkAreaJPanel.getDocument_0();
        local frameNode = document.createElement_1(::CanvasDom.staticGet_FRAME());
        local angleNode = document.createElement_1(::CanvasDom.staticGet_ROTATE());
        local angleTextNode = document.createTextNode_1(::jcall(this.getAngle_0(), "toString_0"));
        angleNode.appendChild_1(angleTextNode);
        local sizeNode = this.getPointNode_2(::PointFactory.getInstance_0().createXY_2(this.getDimension_0().getWidth_0(), this.getDimension_0().getHeight_0()), ::CanvasDom.staticGet_SIZE());
        local zoomNode = document.createElement_1(::CanvasDom.staticGet_ZOOM());
        local zoomTextNode = document.createTextNode_1(::jcall(this.getGrid_0().getZoom_0(), "toString_0"));
        zoomNode.appendChild_1(zoomTextNode);
        local gridNode = document.createElement_1(::CanvasDom.staticGet_GRID());
        local gridSizeNode = this.getPointNode_2(this.getGrid_0().grid, ::CanvasDom.staticGet_SIZE());
        gridNode.appendChild_1(gridSizeNode);
        local enableNode = document.createElement_1(::CanvasDom.staticGet_ENABLED());
        local enableTextNode = document.createTextNode_1(::jcall(this.getGrid_0().isGridOn_0(), "toString_0"));
        enableNode.appendChild_1(enableTextNode);
        gridNode.appendChild_1(enableNode);
        local possibleNode = document.createElement_1(::CanvasDom.staticGet_POSSIBLE());
        local possibleTextNode = document.createTextNode_1(::jcall(this.getGrid_0().isGridPossible_0(), "toString_0"));
        possibleNode.appendChild_1(possibleTextNode);
        gridNode.appendChild_1(possibleNode);
        local realSizeNode = document.createElement_1(::CanvasDom.staticGet_REAL_SIZE());
        local vectorCenterGenerator = ::VectorCenterGenerator().jinit_VectorCenterGenerator_0();
        vectorCenterGenerator.calculate_1(this.getGraphicItemHashMap_0());
        local widthNode = document.createElement_1(this.graphicsStrings.WIDTH);
        local widthTextNode = document.createTextNode_1(::Integer.toString_1(vectorCenterGenerator.getWidth_0()));
        widthNode.appendChild_1(widthTextNode);
        realSizeNode.appendChild_1(widthNode);
        local heightNode = document.createElement_1(this.graphicsStrings.HEIGHT);
        local heightTextNode = document.createTextNode_1(::Integer.toString_1(vectorCenterGenerator.getHeight_0()));
        heightNode.appendChild_1(heightTextNode);
        realSizeNode.appendChild_1(heightNode);
        frameNode.appendChild_1(angleNode);
        frameNode.appendChild_1(sizeNode);
        frameNode.appendChild_1(zoomNode);
        frameNode.appendChild_1(gridNode);
        frameNode.appendChild_1(realSizeNode);
        local graphicItemNode = document.createElement_1(::CanvasDom.staticGet_GRAPHICITEMS());
        local graphicItemArray = this.getGraphicItemHashMap_0().keySet_0().toArray_0();
        local size = graphicItemArray.len();
        for (local index = 0; (index < size); index++) {
            local item = this.graphicItemHashMap.get_1(graphicItemArray[index]);
            if ((::jcall(item, "getName_0") == ::LinesGraphicItem.getStaticName_0())) {
                if (item.isValid_0()) {
                    graphicItemNode.appendChild_1(item.toDom_1(this));
                }
            }
        }
        frameNode.appendChild_1(graphicItemNode);
        return frameNode;
    }
    

    function getDimension_0() {
        return this.dimension;
    }
    

    function setDimension_1(dimension) {
        this.dimension = dimension;
    }
    

    function getGrid_0() {
        return this.grid;
    }
}


