/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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

::TiledLayerUtil <- class(::JObject) {
    static jclassname = "TiledLayerUtil";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    static jclinitstate = [0, "TiledLayerUtil"];

    function initFields_TiledLayerUtil() {
    }

    function jinit_TiledLayerUtil_0() {
        if (::TiledLayerUtil.jclinitstate[0] != 3) ::jclinit(::TiledLayerUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TiledLayerUtil();
        return this;
    }
    function staticGet_instance() {
        if (::TiledLayerUtil.jclinitstate[0] != 3) {
            ::jclinit(::TiledLayerUtil);
            if (!("TiledLayerUtil.instance" in ::jstatic)) {
                ::jstatic["TiledLayerUtil.instance"] <- null;
                ::jstatic["TiledLayerUtil.instance"] <- ::TiledLayerUtil().jinit_TiledLayerUtil_0();
            }
        }
        return ::jstatic["TiledLayerUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::TiledLayerUtil.jclinitstate[0] != 3) ::jclinit(::TiledLayerUtil);
        ::jstatic["TiledLayerUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::TiledLayerUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::TiledLayerUtil.staticGet_instance();
    }
    

    function keepOnBorderdMapX_4(terrainTiledLayer, x, width, mapBorderBufferWidth) {
        local newX = x;
        local maxRight = ::jint(::jint(terrainTiledLayer.getWidth_0() - width) - mapBorderBufferWidth);
        if ((::jint(x + width) > maxRight)) {
            newX = maxRight;
        }
        if ((x < mapBorderBufferWidth)) {
            newX = mapBorderBufferWidth;
        }
        return newX;
    }
    

    function keepOnBorderdMapY_4(terrainTiledLayer, y, height, mapBorderBufferHeight) {
        local newY = y;
        local maxBottom = ::jint(::jint(terrainTiledLayer.getHeight_0() - height) - mapBorderBufferHeight);
        if ((::jint(y + height) > maxBottom)) {
            newY = maxBottom;
        }
        if ((y < mapBorderBufferHeight)) {
            newY = mapBorderBufferHeight;
        }
        return newY;
    }
    

    function keepOnMapX_3(terrainTiledLayer, x, width) {
        local newX = x;
        local maxRight = ::jint(terrainTiledLayer.getWidth_0() - width);
        if ((x >= maxRight)) {
            newX = maxRight;
        }
        if ((x < 0)) {
            newX = 0;
        }
        return newX;
    }
    

    function keepOnMapY_3(terrainTiledLayer, y, height) {
        local newY = y;
        local maxBottom = ::jint(terrainTiledLayer.getHeight_0() - height);
        if ((y >= maxBottom)) {
            newY = maxBottom;
        }
        if ((y < 0)) {
            newY = 0;
        }
        return newY;
    }
}


