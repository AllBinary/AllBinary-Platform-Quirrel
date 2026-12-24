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
// package org.allbinary.math

::RectangleCollisionUtil <- class(::JObject) {
    static jclassname = "RectangleCollisionUtil";
    static jpackage = "org.allbinary.math";
    static jinterfaces = " ";
    static jclinitstate = [0, "RectangleCollisionUtil"];

    function initFields_RectangleCollisionUtil() {
    }
    function staticGet_instance() {
        if (::RectangleCollisionUtil.jclinitstate[0] != 3) {
            ::jclinit(::RectangleCollisionUtil);
            if (!("RectangleCollisionUtil.instance" in ::jstatic)) {
                ::jstatic["RectangleCollisionUtil.instance"] <- null;
                ::jstatic["RectangleCollisionUtil.instance"] <- ::RectangleCollisionUtil().jinit_RectangleCollisionUtil_0();
            }
        }
        return ::jstatic["RectangleCollisionUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::RectangleCollisionUtil.jclinitstate[0] != 3) ::jclinit(::RectangleCollisionUtil);
        ::jstatic["RectangleCollisionUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::RectangleCollisionUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::RectangleCollisionUtil.staticGet_instance();
    }
    

    function jinit_RectangleCollisionUtil_0() {
        if (::RectangleCollisionUtil.jclinitstate[0] != 3) ::jclinit(::RectangleCollisionUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_RectangleCollisionUtil();
        return this;
    }
    

    function isCollision_8(rectX1, rectY1, rectX2, rectY2, rect2X1, rect2Y1, rect2X2, rect2Y2) {
        if (((((rect2X1 >= rectX2) || (rect2Y1 >= rectY2)) || (rect2X2 <= rectX1)) || (rect2Y2 <= rectY1))) {
            return false;
        } else {
            return true;
        }
    }
    

    function isInside_6(rectX1, rectY1, rectX2, rectY2, x, y) {
        if (((((x >= rectX2) || (y >= rectY2)) || (x <= rectX1)) || (y <= rectY1))) {
            return false;
        } else {
            return true;
        }
    }
}


