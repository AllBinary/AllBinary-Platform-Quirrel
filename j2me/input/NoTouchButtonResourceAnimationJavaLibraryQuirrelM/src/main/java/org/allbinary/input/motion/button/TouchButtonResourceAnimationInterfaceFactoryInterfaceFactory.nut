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


