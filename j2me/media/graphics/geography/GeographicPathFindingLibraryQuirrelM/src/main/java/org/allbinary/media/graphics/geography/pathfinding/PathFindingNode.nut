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
// package org.allbinary.media.graphics.geography.pathfinding

::PathFindingNode <- class(::JObject) {
    static jclassname = "PathFindingNode";
    static jpackage = "org.allbinary.media.graphics.geography.pathfinding";
    static jinterfaces = " ";
    parent = null;
    geographicMapCellPosition = null;

    function initFields_PathFindingNode() {
        this.parent = ::NullUtil.getInstance_0().NULL_OBJECT;
        this.geographicMapCellPosition = ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION();
    }
    

    function jinit_PathFindingNode_2(parent, geographicMapCellPosition) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_PathFindingNode();
        this.parent = parent;
        this.setGeographicMapCellPositionP_1(geographicMapCellPosition);
        if ((this.geographicMapCellPosition == ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION())) {
            throw ::Exception().jinit_Exception_1("No GeographicMapCellPosition");
        }
        return this;
    }
    

    function getParentP_0() {
        return this.parent;
    }
    

    function setGeographicMapCellPositionP_1(geographicMapCellPosition) {
        this.geographicMapCellPosition = geographicMapCellPosition;
    }
    

    function toString_0() {
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::jcall(::jgetclass(this), "getName_0"));
        stringBuffer.append_1(::CommonLabels.getInstance_0().COLON_SEP);
        stringBuffer.append_1(" Path: ");
        stringBuffer.append_1(::jcall(this.geographicMapCellPosition, "toString_0"));
        local pathFindingNode = this.getParentP_0();
        while ((pathFindingNode != null)) {
            stringBuffer.append_1(::jcall(pathFindingNode.geographicMapCellPosition, "toString_0"));
            stringBuffer.append_1(::CommonSeps.getInstance_0().SPACE);
            pathFindingNode = pathFindingNode.getParentP_0();
        }
        return ::jcall(stringBuffer, "toString_0");
    }
}


