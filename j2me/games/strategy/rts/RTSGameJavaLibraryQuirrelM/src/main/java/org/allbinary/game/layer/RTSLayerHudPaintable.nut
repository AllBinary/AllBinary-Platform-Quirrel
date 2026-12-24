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

::RTSLayerHudPaintable <- class(::SelectionHudPaintable) {
    static jclassname = "RTSLayerHudPaintable";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " UpdateMyFontInterface ";
    static jclinitstate = [0, "RTSLayerHudPaintable"];
    weaponProperties = null;
    rtsLayer = null;
    costY = 0;
    costY1 = 0;
    fontHeight = 0;

    function initFields_RTSLayerHudPaintable() {
        this.weaponProperties = ::StringUtil.getInstance_0().getArrayInstance_0();
        this.rtsLayer = ::CollidableDestroyableDamageableLayer.getNullInstance_0();
        ;
        ;
        ;
    }
    function staticGet_instance() {
        if (::RTSLayerHudPaintable.jclinitstate[0] != 3) {
            ::jclinit(::RTSLayerHudPaintable);
            if (!("RTSLayerHudPaintable.instance" in ::jstatic)) {
                ::jstatic["RTSLayerHudPaintable.instance"] <- null;
                ::jstatic["RTSLayerHudPaintable.instance"] <- ::RTSLayerHudPaintable().jinit_RTSLayerHudPaintable_0();
            }
        }
        return ::jstatic["RTSLayerHudPaintable.instance"];
    }
    function staticSet_instance(value) {
        if (::RTSLayerHudPaintable.jclinitstate[0] != 3) ::jclinit(::RTSLayerHudPaintable);
        ::jstatic["RTSLayerHudPaintable.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::RTSLayerHudPaintable, ["instance"]);
    }
    

    function getInstance_0() {
        return ::RTSLayerHudPaintable.staticGet_instance();
    }
    

    function jinit_RTSLayerHudPaintable_0() {
        if (::RTSLayerHudPaintable.jclinitstate[0] != 3) ::jclinit(::RTSLayerHudPaintable);
        ::SelectionHudPaintable.jinit_SelectionHudPaintable_0.call(this);
        this.initFields_RTSLayerHudPaintable();
        return this;
    }
    

    function updateMeasurement_1(graphics) {
        ::SelectionHudPaintable.updateMeasurement_1.call(this, graphics);
        local font = graphics.getFont_0();
        this.fontHeight = font.getHeight_0();
        this.costY1 = ((this.y + (::jint((::jint(this.weaponProperties.len() + 1)) * this.fontHeight))));
        if (!::AndroidUtil.isAndroid_0()) {
            this.costY = this.costY1;
        } else {
            this.costY = ((this.y + (::jint((::jint(this.weaponProperties.len() + 2)) * this.fontHeight))));
        }
    }
    

    function updateSelectionInfo_0() {
        this.setName_1(::jcall(this.getRtsLayer_0(), "getName_0"));
        local partInterface = this.getRtsLayer_0().getPartInterfaceArray_0()[0];
        this.weaponProperties = partInterface.getWeaponProperties_0().toStringArray_0();
        this.myFontProcessor = this.updateMyFontProcessor;
    }
    

    function paint_1(graphics) {
        ::SelectionHudPaintable.paint_1.call(this, graphics);
        local size = this.weaponProperties.len();
        for (local index = 0; (index < size); index++) {
            graphics.drawString_4(this.weaponProperties[index], this.textX, (this.y + (::jint((::jint(index + 1)) * this.fontHeight))), 0);
        }
    }
    

    function setRtsLayer_1(rtsLayer) {
        this.rtsLayer = rtsLayer;
    }
    

    function getRtsLayer_0() {
        return this.rtsLayer;
    }
}


