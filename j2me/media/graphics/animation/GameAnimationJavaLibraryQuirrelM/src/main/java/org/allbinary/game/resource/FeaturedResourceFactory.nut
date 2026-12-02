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
// package org.allbinary.game.resource

::FeaturedResourceFactory <- class(::JObject) {
    static jclassname = "FeaturedResourceFactory";
    static jpackage = "org.allbinary.game.resource";
    static jinterfaces = " ";
    logUtil = null;
    list = null;
    commonStrings = null;
    ANIMATION_FEATURES = null;
    IMAGE_LABEL = null;
    IMAGE_GRAPHICS_ARRAY = null;
    IMAGE_GRAPHICS_ROTATION = null;
    SPRITE_QUARTER = null;
    SPRITE_FULL = null;
    IS_LOADING_LEVEL_LABEL = null;
    IS_FEATURE = null;
    GAME_FEATURE_CONTROLLED = null;

    function initFields_FeaturedResourceFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.list = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.ANIMATION_FEATURES = "Animation Features: Vector: ";
        this.IMAGE_LABEL = " Image: ";
        this.IMAGE_GRAPHICS_ARRAY = "Image Array: ";
        this.IMAGE_GRAPHICS_ROTATION = "Image Rotate: ";
        this.SPRITE_QUARTER = " Sprite Quarter: ";
        this.SPRITE_FULL = " Sprite Full: ";
        this.IS_LOADING_LEVEL_LABEL = " isLoadingLevel ";
        this.IS_FEATURE = " isFeature: ";
        this.GAME_FEATURE_CONTROLLED = "GameFeatureControlledInterface: ";
    }
    

    function jinit_FeaturedResourceFactory_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_FeaturedResourceFactory();
        return this;
    }
    

    function init_1(level) {
        local size = this.list.size_0();
        for (local index = 0; (index < size); index++) {
            local featureInterface = this.list.objectArray[index];
            local isLoadingLevel = featureInterface.isLoadingLevel_1(level);
            local isFeature = featureInterface.isFeature_0();
            this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.GAME_FEATURE_CONTROLLED).append_1(::jcall(featureInterface, "toString_0")).append_1(this.IS_LOADING_LEVEL_LABEL).append_1(::ResourceLoadingLevelFactory.getInstance_0().getLevelString_1(level)).append_1(::CommonSeps.getInstance_0().COLON_SEP).appendboolean_1(isLoadingLevel).append_1(this.IS_FEATURE).appendboolean_1(isFeature), "toString_0"), this, this.commonStrings.INIT);
            if ((isLoadingLevel && isFeature)) {
                featureInterface.init_1(level);
            }
        }
        local features = ::Features.getInstance_0();
        local graphicsFeatureFactory = ::GraphicsFeatureFactory.getInstance_0();
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(this.ANIMATION_FEATURES);
        stringBuffer.appendboolean_1(features.isFeature_1(graphicsFeatureFactory.VECTOR_GRAPHICS));
        stringBuffer.append_1(this.IMAGE_LABEL);
        stringBuffer.appendboolean_1(features.isFeature_1(graphicsFeatureFactory.IMAGE_GRAPHICS));
        this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, this.commonStrings.INIT);
        if (features.isFeature_1(graphicsFeatureFactory.IMAGE_GRAPHICS)) {
            stringBuffer.delete_2(0, ::jcall(stringBuffer, "length_0"));
            stringBuffer.append_1(this.IMAGE_GRAPHICS_ARRAY);
            stringBuffer.appendboolean_1(features.isFeature_1(graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS));
            stringBuffer.append_1(this.IMAGE_GRAPHICS_ROTATION);
            stringBuffer.appendboolean_1(features.isFeature_1(graphicsFeatureFactory.IMAGE_TO_ARRAY_GRAPHICS));
            stringBuffer.append_1(this.SPRITE_QUARTER);
            stringBuffer.appendboolean_1(features.isFeature_1(graphicsFeatureFactory.SPRITE_QUARTER_ROTATION_GRAPHICS));
            stringBuffer.append_1(this.SPRITE_FULL);
            stringBuffer.appendboolean_1(features.isFeature_1(graphicsFeatureFactory.SPRITE_FULL_GRAPHICS));
            this.logUtil.putF_3(::jcall(stringBuffer, "toString_0"), this, this.commonStrings.INIT);
        }
    }
    

    function clear_0() {
        this.list.clear_0();
    }
    

    function add_1(featureInterface) {
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::CommonLabels.getInstance_0().START_LABEL).append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", featureInterface)), "toString_0"), this, this.commonStrings.ADD);
        this.list.add_1(featureInterface);
    }
    

    function getList_0() {
        return this.list;
    }
}


