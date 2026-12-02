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
// package org.allbinary.game.graphics.hud

::HudGraphicsPosition <- class(::JObject) {
    static jclassname = "HudGraphicsPosition";
    static jpackage = "org.allbinary.game.graphics.hud";
    static jinterfaces = " ";
    anchor = 0;
    point = null;

    function initFields_HudGraphicsPosition() {
        this.anchor = 0;
        this.point = ::PointFactory.getInstance_0().ZERO_ZERO;
    }
    function staticGet_NULL_HUD_GRAPHICS_POSITION() {
        if (!("HudGraphicsPosition.NULL_HUD_GRAPHICS_POSITION" in ::jstatic)) {
            ::jstatic["HudGraphicsPosition.NULL_HUD_GRAPHICS_POSITION"] <- null;
            ::jstatic["HudGraphicsPosition.NULL_HUD_GRAPHICS_POSITION"] <- ::HudGraphicsPosition().jinit_HudGraphicsPosition_2(::PointFactory.getInstance_0().ZERO_ZERO, 9);
        }
        return ::jstatic["HudGraphicsPosition.NULL_HUD_GRAPHICS_POSITION"];
    }
    function staticSet_NULL_HUD_GRAPHICS_POSITION(value) {
        ::jstatic["HudGraphicsPosition.NULL_HUD_GRAPHICS_POSITION"] <- value;
        return value;
    };
    

    function jinit_HudGraphicsPosition_2(point, anchor) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_HudGraphicsPosition();
        this.setAnchor_1(anchor);
        this.setPoint_1(point);
        return this;
    }
    

    function getAnchor_0() {
        return this.anchor;
    }
    

    function setAnchor_1(anchor) {
        this.anchor = anchor;
    }
    

    function getPoint_0() {
        return this.point;
    }
    

    function setPoint_1(point) {
        this.point = point;
    }
}


