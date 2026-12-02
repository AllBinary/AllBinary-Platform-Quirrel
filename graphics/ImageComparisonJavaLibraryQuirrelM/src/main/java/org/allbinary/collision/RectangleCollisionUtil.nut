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
// package org.allbinary.collision

::RectangleCollisionUtil <- class(::JObject) {
    static jclassname = "RectangleCollisionUtil";
    static jpackage = "org.allbinary.collision";
    static jinterfaces = " ";

    function initFields_RectangleCollisionUtil() {
    }
    

    function jinit_RectangleCollisionUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_RectangleCollisionUtil();
        return this;
    }
    

    // jquirrel overload: Rectangle GPoint
    function isCollision_2_jo1(rectangle, point) {
        if (((((point.getX_0() > (::jint(rectangle.x + rectangle.getWidth_0()))) || (point.getY_0() > (::jint(rectangle.y + rectangle.getHeight_0())))) || (point.getX_0() < rectangle.x)) || (point.getY_0() < rectangle.y))) {
            return false;
        } else {
            return true;
        }
    }
    

    // jquirrel overload: Rectangle Rectangle
    function isCollision_2_jo2(rectangle1, rectangle2) {
        return ::RectangleCollisionUtil.isCollision_8(rectangle1.x, rectangle1.y, ::jint(rectangle1.x + rectangle1.width), ::jint(rectangle1.y + rectangle1.height), rectangle2.x, rectangle2.y, ::jint(rectangle2.x + rectangle2.width), ::jint(rectangle2.y + rectangle2.height));
    }

    // Quirrel: Java overloads of isCollision_2 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function isCollision_2(jarg0, jarg1) {
        if (::jquirreloverload([jarg0, jarg1], "Rectangle GPoint")) return this.isCollision_2_jo1(jarg0, jarg1);
        return this.isCollision_2_jo2(jarg0, jarg1);
    }
    

    function isCollision_8(rectX1, rectY1, rectX2, rectY2, rect2X1, rect2Y1, rect2X2, rect2Y2) {
        if (((((rect2X1 >= rectX2) || (rect2Y1 >= rectY2)) || (rect2X2 <= rectX1)) || (rect2Y2 <= rectY1))) {
            return false;
        } else {
            return true;
        }
    }
}


