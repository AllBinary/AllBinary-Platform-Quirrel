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
// package org.allbinary.game.layer.pickup

::IconLayer <- class(::AllBinaryLayer) {
    static jclassname = "IconLayer";
    static jpackage = "org.allbinary.game.layer.pickup";
    static jinterfaces = " ";
    static jclinitstate = [0, "IconLayer"];
    animationInterface = null;

    function initFields_IconLayer() {
        ;
    }
    function staticGet_NULL_ICON_LAYER() {
        if (::IconLayer.jclinitstate[0] != 3) {
            ::jclinit(::IconLayer);
            if (!("IconLayer.NULL_ICON_LAYER" in ::jstatic)) {
                ::jstatic["IconLayer.NULL_ICON_LAYER"] <- null;
                ::jstatic["IconLayer.NULL_ICON_LAYER"] <- ::IconLayer().jinit_IconLayer_3(::NullAnimationFactory.getFactoryInstance_0().getInstance_1(0), 0, 0);
            }
        }
        return ::jstatic["IconLayer.NULL_ICON_LAYER"];
    }
    function staticSet_NULL_ICON_LAYER(value) {
        if (::IconLayer.jclinitstate[0] != 3) ::jclinit(::IconLayer);
        ::jstatic["IconLayer.NULL_ICON_LAYER"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::IconLayer, ["NULL_ICON_LAYER"]);
    }
    

    function jinit_IconLayer_3(animationInterface, width, height) {
        if (::IconLayer.jclinitstate[0] != 3) ::jclinit(::IconLayer);
        ::AllBinaryLayer.jinit_AllBinaryLayer_3.call(this, ::StringUtil.getInstance_0().EMPTY_STRING, ::Rectangle().jinit_Rectangle_3(::PointFactory.getInstance_0().ZERO_ZERO, width, height), ::ViewPosition.getInstanceD_0());
        this.initFields_IconLayer();
        this.animationInterface = animationInterface;
        return this;
    }
    

    function paint_1(graphics) {
        this.animationInterface.paintXY_3(graphics, this.x, this.y);
    }
    

    function paintThreed_1(graphics) {
        this.animationInterface.paintThreedXYZ_4(graphics, this.x, this.y, this.z);
    }
    

    function getAnimationInterface_0() {
        return this.animationInterface;
    }
}


