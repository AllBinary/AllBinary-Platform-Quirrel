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
// package org.allbinary.game.configuration.feature

::GraphicsFeatureFactory <- class(::JObject) {
    static jclassname = "GraphicsFeatureFactory";
    static jpackage = "org.allbinary.game.configuration.feature";
    static jinterfaces = " ";
    static jclinitstate = [0, "GraphicsFeatureFactory"];
    NONE = null;
    TRANSPARENT_IMAGE_CREATION = null;
    IMAGE_GRAPHICS = null;
    IMAGE_ROTATION_ON_THE_FLY = null;
    IMAGE_TO_ARRAY_GRAPHICS = null;
    SPRITE_QUARTER_ROTATION_GRAPHICS = null;
    SPRITE_FULL_GRAPHICS = null;
    VECTOR_GRAPHICS = null;
    VECTOR_TO_IMAGE_GRAPHICS = null;

    function initFields_GraphicsFeatureFactory() {
        this.NONE = ::GraphicsFeature().jinit_GraphicsFeature_1(::StringUtil.getInstance_0().NULL_STRING);
        this.TRANSPARENT_IMAGE_CREATION = ::GraphicsFeature().jinit_GraphicsFeature_1("Transparent Image Creation");
        this.IMAGE_GRAPHICS = ::GraphicsFeature().jinit_GraphicsFeature_1("Image Graphics");
        this.IMAGE_ROTATION_ON_THE_FLY = ::GraphicsFeature().jinit_GraphicsFeature_1("Image Rotated On The Fly");
        this.IMAGE_TO_ARRAY_GRAPHICS = ::GraphicsFeature().jinit_GraphicsFeature_1("Image To Array Graphics");
        this.SPRITE_QUARTER_ROTATION_GRAPHICS = ::GraphicsFeature().jinit_GraphicsFeature_1("Sprite Quarter Rotation Graphics");
        this.SPRITE_FULL_GRAPHICS = ::GraphicsFeature().jinit_GraphicsFeature_1("Sprite Full Rotation Graphics");
        this.VECTOR_GRAPHICS = ::GraphicsFeature().jinit_GraphicsFeature_1("BasicArrayList Graphics");
        this.VECTOR_TO_IMAGE_GRAPHICS = ::GraphicsFeature().jinit_GraphicsFeature_1("BasicArrayList To Image Graphics");
    }
    function staticGet_instance() {
        if (::GraphicsFeatureFactory.jclinitstate[0] != 3) {
            ::jclinit(::GraphicsFeatureFactory);
            if (!("GraphicsFeatureFactory.instance" in ::jstatic)) {
                ::jstatic["GraphicsFeatureFactory.instance"] <- null;
                ::jstatic["GraphicsFeatureFactory.instance"] <- ::GraphicsFeatureFactory().jinit_GraphicsFeatureFactory_0();
            }
        }
        return ::jstatic["GraphicsFeatureFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::GraphicsFeatureFactory.jclinitstate[0] != 3) ::jclinit(::GraphicsFeatureFactory);
        ::jstatic["GraphicsFeatureFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::GraphicsFeatureFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::GraphicsFeatureFactory.staticGet_instance();
    }
    

    function jinit_GraphicsFeatureFactory_0() {
        if (::GraphicsFeatureFactory.jclinitstate[0] != 3) ::jclinit(::GraphicsFeatureFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_GraphicsFeatureFactory();
        return this;
    }
}


