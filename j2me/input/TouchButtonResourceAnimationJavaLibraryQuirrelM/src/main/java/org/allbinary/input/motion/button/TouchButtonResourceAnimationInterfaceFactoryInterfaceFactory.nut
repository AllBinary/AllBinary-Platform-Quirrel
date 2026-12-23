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
// package org.allbinary.input.motion.button

::TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory <- class(::BaseResourceAnimationInterfaceFactoryInterfaceFactory) {
    static jclassname = "TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory";
    static jpackage = "org.allbinary.input.motion.button";
    static jinterfaces = " ";

    function initFields_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory() {
    }
    

    function createFactory_0() {
        return ::TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory().jinit_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory_1("TouchButton Animations");
    }
    

    function jinit_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory_1(name) {
        ::BaseResourceAnimationInterfaceFactoryInterfaceFactory.jinit_BaseResourceAnimationInterfaceFactoryInterfaceFactory_4.call(this, name, ::StdUtil.getInstance_0().createHashtable_0(), ::StdUtil.getInstance_0().createHashtable_0(), ::StdUtil.getInstance_0().createHashtable_0());
        this.initFields_TouchButtonResourceAnimationInterfaceFactoryInterfaceFactory();
        return this;
    }
    

    function init_1(level) {
        this.initImageCache_2(::ImageCacheFactory.getInstance_0(), level);
    }
    

    function initImageCache_2(imageCache, level) {
        if (this.isInitialized_0()) {
            return;
        }
        local portion = 140;
        local loadingString = ::jcall(::StringMaker().jinit_StringMaker_0().append_1(this.toString_0()).append_1(" Loading: "), "toString_0");
        local index = 0;
        local progressCanvas = ::ProgressCanvasFactory.getInstance_0();
        progressCanvas.addPortion_3(portion, loadingString, (index++ == 2147483647 ? (index -= 4294967296) + 4294967295 : index - 1));
        local touchButtonBlankResource = ::TouchButtonBlankResource.getInstance_0();
        local touchButtonGenericActionResource = ::TouchButtonGenericActionResource.getInstance_0();
        local touchButtonStartResource = ::TouchButtonStartResource.getInstance_0();
        local touchButtonUpResource = ::TouchButtonUpResource.getInstance_0();
        local touchButtonDownResource = ::TouchButtonDownResource.getInstance_0();
        local touchButtonTurnLeftResource = ::TouchButtonTurnLeftResource.getInstance_0();
        local touchButtonTurnRightResource = ::TouchButtonTurnRightResource.getInstance_0();
        local touchButtonStrafeLeftResource = ::TouchButtonStrafeLeftResource.getInstance_0();
        local touchButtonStrafeRightResource = ::TouchButtonStrafeRightResource.getInstance_0();
        local touchButtonBlankResourceImage = imageCache.getWithKey_1(touchButtonBlankResource.RESOURCE);
        local touchButtonGenericActionResourceImage = imageCache.getWithKey_1(touchButtonGenericActionResource.RESOURCE);
        local touchButtonStartResourceImage = imageCache.getWithKey_1(touchButtonStartResource.RESOURCE);
        local touchButtonUpResourceImage = imageCache.getWithKey_1(touchButtonUpResource.RESOURCE);
        local touchButtonDownResourceImage = imageCache.getWithKey_1(touchButtonDownResource.RESOURCE);
        local touchButtonTurnLeftResourceImage = imageCache.getWithKey_1(touchButtonTurnLeftResource.RESOURCE);
        local touchButtonTurnRightResourceImage = imageCache.getWithKey_1(touchButtonTurnRightResource.RESOURCE);
        local touchButtonStrafeLeftResourceImage = imageCache.getWithKey_1(touchButtonStrafeLeftResource.RESOURCE);
        local touchButtonStrafeRightResourceImage = imageCache.getWithKey_1(touchButtonStrafeRightResource.RESOURCE);
        local nullAnimationFactory = ::NullAnimationFactory.getFactoryInstance_0();
        if (::OperatingSystemFactory.getInstance_0().getOperatingSystemInstance_0().isOverScan_0()) {
            imageCache.getWithKey_1(::TouchButtonStartResource.getInstance_0().HINT);
        }
        progressCanvas.addPortion_3(portion, loadingString, (index++ == 2147483647 ? (index -= 4294967296) + 4294967295 : index - 1));
        local imageCompleteUtil = ::ImageCompleteUtil.getInstance_0();
        progressCanvas.addPortion_3(portion, loadingString, (index++ == 2147483647 ? (index -= 4294967296) + 4294967295 : index - 1));
        imageCompleteUtil.waitForImage_2(touchButtonBlankResourceImage, touchButtonBlankResource.RESOURCE);
        this.add_2(touchButtonBlankResource.RESOURCE, ::OneRowSpriteIndexedAnimationFactory.createFactory_2(touchButtonBlankResourceImage, ::AnimationBehaviorFactory.getInstance_0()));
        this.add_2(touchButtonBlankResource.HINT, nullAnimationFactory);
        progressCanvas.addPortion_3(portion, loadingString, (index++ == 2147483647 ? (index -= 4294967296) + 4294967295 : index - 1));
        imageCompleteUtil.waitForImage_2(touchButtonGenericActionResourceImage, touchButtonGenericActionResource.RESOURCE);
        this.add_2(touchButtonGenericActionResource.RESOURCE, ::OneRowSpriteIndexedAnimationFactory.createFactory_2(touchButtonGenericActionResourceImage, ::AnimationBehaviorFactory.getInstance_0()));
        this.add_2(touchButtonGenericActionResource.HINT, nullAnimationFactory);
        progressCanvas.addPortion_3(portion, loadingString, (index++ == 2147483647 ? (index -= 4294967296) + 4294967295 : index - 1));
        imageCompleteUtil.waitForImage_2(touchButtonStartResourceImage, touchButtonStartResource.RESOURCE);
        this.add_2(touchButtonStartResource.RESOURCE, ::OneRowSpriteIndexedAnimationFactory.createFactory_2(touchButtonStartResourceImage, ::AnimationBehaviorFactory.getInstance_0()));
        progressCanvas.addPortion_3(portion, loadingString, (index++ == 2147483647 ? (index -= 4294967296) + 4294967295 : index - 1));
        imageCompleteUtil.waitForImage_2(touchButtonUpResourceImage, touchButtonUpResource.RESOURCE);
        this.add_2(touchButtonUpResource.RESOURCE, ::OneRowSpriteIndexedAnimationFactory.createFactory_2(touchButtonUpResourceImage, ::AnimationBehaviorFactory.getInstance_0()));
        this.add_2(touchButtonUpResource.HINT, nullAnimationFactory);
        progressCanvas.addPortion_3(portion, loadingString, (index++ == 2147483647 ? (index -= 4294967296) + 4294967295 : index - 1));
        imageCompleteUtil.waitForImage_2(touchButtonDownResourceImage, touchButtonDownResource.RESOURCE);
        this.add_2(touchButtonDownResource.RESOURCE, ::OneRowSpriteIndexedAnimationFactory.createFactory_2(touchButtonDownResourceImage, ::AnimationBehaviorFactory.getInstance_0()));
        this.add_2(touchButtonDownResource.HINT, nullAnimationFactory);
        progressCanvas.addPortion_3(portion, loadingString, (index++ == 2147483647 ? (index -= 4294967296) + 4294967295 : index - 1));
        imageCompleteUtil.waitForImage_2(touchButtonTurnLeftResourceImage, touchButtonTurnLeftResource.RESOURCE);
        this.add_2(touchButtonTurnLeftResource.RESOURCE, ::OneRowSpriteIndexedAnimationFactory.createFactory_2(touchButtonTurnLeftResourceImage, ::AnimationBehaviorFactory.getInstance_0()));
        this.add_2(touchButtonTurnLeftResource.HINT, nullAnimationFactory);
        progressCanvas.addPortion_3(portion, loadingString, (index++ == 2147483647 ? (index -= 4294967296) + 4294967295 : index - 1));
        imageCompleteUtil.waitForImage_2(touchButtonTurnRightResourceImage, touchButtonTurnRightResource.RESOURCE);
        this.add_2(touchButtonTurnRightResource.RESOURCE, ::OneRowSpriteIndexedAnimationFactory.createFactory_2(touchButtonTurnRightResourceImage, ::AnimationBehaviorFactory.getInstance_0()));
        this.add_2(touchButtonTurnRightResource.HINT, nullAnimationFactory);
        progressCanvas.addPortion_3(portion, loadingString, (index++ == 2147483647 ? (index -= 4294967296) + 4294967295 : index - 1));
        imageCompleteUtil.waitForImage_2(touchButtonStrafeLeftResourceImage, touchButtonStrafeLeftResource.RESOURCE);
        this.add_2(touchButtonStrafeLeftResource.RESOURCE, ::OneRowSpriteIndexedAnimationFactory.createFactory_2(touchButtonStrafeLeftResourceImage, ::AnimationBehaviorFactory.getInstance_0()));
        this.add_2(touchButtonStrafeLeftResource.HINT, nullAnimationFactory);
        progressCanvas.addPortion_3(portion, loadingString, (index++ == 2147483647 ? (index -= 4294967296) + 4294967295 : index - 1));
        imageCompleteUtil.waitForImage_2(touchButtonStrafeRightResourceImage, touchButtonStrafeRightResource.RESOURCE);
        this.add_2(touchButtonStrafeRightResource.RESOURCE, ::OneRowSpriteIndexedAnimationFactory.createFactory_2(touchButtonStrafeRightResourceImage, ::AnimationBehaviorFactory.getInstance_0()));
        this.add_2(touchButtonStrafeRightResource.HINT, nullAnimationFactory);
        if (::OperatingSystemFactory.getInstance_0().getOperatingSystemInstance_0().isOverScan_0()) {
            local touchButtonStartHintResource = imageCache.getWithKey_1(::TouchButtonStartResource.getInstance_0().HINT);
            this.add_2(touchButtonStartResource.HINT, ::OneRowSpriteIndexedAnimationFactory.createFactory_2(touchButtonStartHintResource, ::AnimationBehaviorFactory.getInstance_0()));
        } else {
            this.add_2(touchButtonStartResource.HINT, nullAnimationFactory);
        }
        ::BaseResourceAnimationInterfaceFactoryInterfaceFactory.init_1.call(this, level);
    }
    

    function isLoadingLevel_1(level) {
        local resourceLoadingLevelFactory = ::ResourceLoadingLevelFactory.getInstance_0();
        if ((level == resourceLoadingLevelFactory.LOAD_TOUCH.getLevel_0())) {
            return true;
        } else {
            return ::BaseResourceAnimationInterfaceFactoryInterfaceFactory.isLoadingLevel_1.call(this, level);
        }
    }
    

    function isFeature_0() {
        if (!::Features.getInstance_0().isDefault_1(::OpenGLFeatureFactory.getInstance_0().OPENGL)) {
            return true;
        } else {
            return false;
        }
    }
}


