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
// package org.allbinary.animation.image

::AllBinaryScreenRelationalImageAnimationInterfaceFactory <- class(::BaseImageAnimationFactory) {
    static jclassname = "AllBinaryScreenRelationalImageAnimationInterfaceFactory";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " ";
    lastImage = null;

    function initFields_AllBinaryScreenRelationalImageAnimationInterfaceFactory() {
        this.lastImage = ::NullImage.staticGet_NULL_IMAGE();
    }
    

    function jinit_AllBinaryScreenRelationalImageAnimationInterfaceFactory_2(image, animationBehaviorFactory) {
        ::BaseImageAnimationFactory.jinit_BaseImageAnimationFactory_7.call(this, image, ::PrimitiveIntUtil.getArrayInstance_0(), 0, 0, 0, 0, animationBehaviorFactory);
        this.initFields_AllBinaryScreenRelationalImageAnimationInterfaceFactory();
        if ((this.lastImage != ::NullImage.staticGet_NULL_IMAGE())) {
            local androidImageInterface = this.lastImage;
            androidImageInterface.getBitmap_0().recycle_0();
        }
        local scale = ::ScreenRelationalUtil.getInstance_0().getScaleImage_1(image);
        this.lastImage = ::ImageScaleUtil.getInstance_0().createImage_5(::GameFeatureImageCacheFactory.getInstance_0(), this.getImage_0(), scale, scale, false);
        return this;
    }
    

    function getInstance_1(instanceId) {
        return ::ImageAnimation().jinit_ImageAnimation_2(this.lastImage, this.animationBehaviorFactory.getOrCreateInstance_0());
    }
}


