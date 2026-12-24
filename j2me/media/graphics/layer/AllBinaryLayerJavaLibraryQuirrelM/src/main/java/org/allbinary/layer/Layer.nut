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
// package org.allbinary.layer

::Layer <- class(::JObject) {
    static jclassname = "Layer";
    static jpackage = "org.allbinary.layer";
    static jinterfaces = " ";
    static jclinitstate = [0, "Layer"];
    logUtil = null;
    x = 0;
    y = 0;
    z = 0;
    width = 0;
    height = 0;
    visible = false;

    function initFields_Layer() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        ;
        this.z = 3;
        ;
        ;
        this.visible = true;
    }
    function staticGet_ID() {
        if (::Layer.jclinitstate[0] != 3) {
            ::jclinit(::Layer);
            if (!("Layer.ID" in ::jstatic)) {
                ::jstatic["Layer.ID"] <- null;
                ::jstatic["Layer.ID"] <- ::SmallIntegerSingletonFactory.getInstance_0().getAt_1(0);
            }
        }
        return ::jstatic["Layer.ID"];
    }
    function staticSet_ID(value) {
        if (::Layer.jclinitstate[0] != 3) ::jclinit(::Layer);
        ::jstatic["Layer.ID"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::Layer, ["ID"]);
    }
    

    function jinit_Layer_2(width, height) {
        if (::Layer.jclinitstate[0] != 3) ::jclinit(::Layer);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_Layer();
        this.setLayerWidth_1(width);
        this.setLayerHeight_1(height);
        return this;
    }
    

    function setPosition_3(x, y, z) {
        this.x = x;
        this.y = y;
        this.z = z;
    }
    

    function moveDXY_2(dx, dy) {
        this.x = ::jint(this.x + dx);
        this.y = ::jint(this.y + dy);
    }
    

    function moveDXYZ_3(dx, dy, dz) {
        this.x = ::jint(this.x + dx);
        this.y = ::jint(this.y + dy);
        this.z = ::jint(this.z + dz);
    }
    

    function getXP_0() {
        return this.x;
    }
    

    function getYP_0() {
        return this.y;
    }
    

    function getZP_0() {
        return this.z;
    }
    

    function getWidth_0() {
        return this.width;
    }
    

    function getHeight_0() {
        return this.height;
    }
    

    function getDepth_0() {
        return 0;
    }
    

    function setVisible_1(visible) {
        this.visible = visible;
    }
    

    function isVisible_0() {
        return this.visible;
    }
    

    function paint_1(graphics) {
        local commonStrings = ::CommonStrings.getInstance_0();
        local canvasStrings = ::CanvasStrings.getInstance_0();
        this.logUtil.putF_3(commonStrings.NOT_IMPLEMENTED, this, canvasStrings.PAINT);
    }
    

    function setLayerWidth_1(width) {
        if ((width < 0)) {
            throw ::IllegalArgumentException().jinit_IllegalArgumentException_0();
        }
        this.width = width;
    }
    

    function setLayerHeight_1(height) {
        if ((height < 0)) {
            throw ::IllegalArgumentException().jinit_IllegalArgumentException_0();
        }
        this.height = height;
    }
    

    function toStringAppend_1(stringBuffer) {
    }
}


