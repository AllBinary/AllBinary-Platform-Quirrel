/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
// package org.allbinary.game.layer

::PathAnimation <- class(::Animation) {
    static jclassname = "PathAnimation";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    logUtil = null;
    linePathAnimation = null;
    pathFindingLayer = null;
    allBinaryGameLayerManagerP = null;
    startColor = null;
    middleColor = null;
    endColor = null;

    function initFields_PathAnimation() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        ;
        this.allBinaryGameLayerManagerP = ::AllBinaryGameLayerManager.getNullInstance_0();
        this.startColor = ::BasicColorFactory.getInstance_0().RED;
        this.middleColor = ::BasicColorFactory.getInstance_0().BLUE;
        this.endColor = ::BasicColorFactory.getInstance_0().GREEN;
    }
    

    function jinit_PathAnimation_2(pathFindingLayer, linePathAnimation) {
        ::Animation.jinit_Animation_0.call(this);
        this.initFields_PathAnimation();
        this.pathFindingLayer = pathFindingLayer;
        this.linePathAnimation = linePathAnimation;
        return this;
    }
    

    function setAllBinaryGameLayerManager_1(allBinaryGameLayerManager) {
        this.allBinaryGameLayerManagerP = allBinaryGameLayerManager;
    }
    

    function nextFrame_0() {
    }
    

    function paintXY_3(graphics, x, y) {
        try {
            local waypointBehaviorBase = this.pathFindingLayer.getWaypointBehavior_0();
            if ((waypointBehaviorBase != null)) {
                local geographicMapCellHistory = waypointBehaviorBase.getCurrentGeographicMapCellHistory_0();
                local list = geographicMapCellHistory.getTracked_0();
                local size = list.size_0();
                if ((size > 0)) {
                    local geographicMapCompositeInterface = this.allBinaryGameLayerManagerP;
                    local geographicMapInterface = geographicMapCompositeInterface.getGeographicMapInterface_0()[0];
                    local tiledLayer = geographicMapInterface.getAllBinaryTiledLayer_0();
                    local geographicMapCellPosition = ::SimpleGeographicMapCellPositionFactory.staticGet_NULL_GEOGRAPHIC_MAP_CELL_POSITION();
                    local nextPoint = null;
                    local point = null;
                    local start = ::jint(size - 2);
                    for (local index = 0; (index < ::jint(size - 1)); index++) {
                        if ((index == start)) {
                            this.setBasicColorP_1(this.startColor);
                            this.basicSetColorUtil.setBasicColorP3_3(graphics, this.getBasicColorP_0(), this.getColor_0());
                        } else if (geographicMapCellHistory.isVisited_1(geographicMapCellPosition)) {
                            this.setBasicColorP_1(this.endColor);
                            this.basicSetColorUtil.setBasicColorP3_3(graphics, this.getBasicColorP_0(), this.getColor_0());
                        } else {
                            this.setBasicColorP_1(this.middleColor);
                            this.basicSetColorUtil.setBasicColorP3_3(graphics, this.getBasicColorP_0(), this.getColor_0());
                        }
                        geographicMapCellPosition = list.get_1(index);
                        point = geographicMapCellPosition.getMidPoint_0();
                        geographicMapCellPosition = list.get_1(::jint(index + 1));
                        nextPoint = geographicMapCellPosition.getMidPoint_0();
                        this.linePathAnimation.paint_4(graphics, point, nextPoint, tiledLayer);
                    }
                }
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.putF_3("Cleared Target", this, ::CanvasStrings.getInstance_0().PAINT);
            } else {
                throw jcaught0;
            }
        }
    }
}


