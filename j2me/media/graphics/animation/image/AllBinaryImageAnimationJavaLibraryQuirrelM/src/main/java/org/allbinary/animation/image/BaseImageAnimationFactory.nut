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

::BaseImageAnimationFactory <- class(::JObject) {
    static jclassname = "BaseImageAnimationFactory";
    static jpackage = "org.allbinary.animation.image";
    static jinterfaces = " AnimationInterfaceFactoryInterface ";
    animationFactoryImageScaleUtil = null;
    image = null;
    animationBehaviorFactory = null;
    sequenceArray = null;
    animationFactoryInitializationVisitor = null;
    scaleProperties = null;

    function initFields_BaseImageAnimationFactory() {
        this.animationFactoryImageScaleUtil = ::AnimationFactoryImageScaleUtil.getInstance_0();
        ;
        ;
        ;
        ;
        this.scaleProperties = ::ScaleProperties.staticGet_instance();
    }
    

    function createFactoryBase_5(image, sequenceArray, width, height, animationBehaviorFactory) {
        return ::BaseImageAnimationFactory().jinit_BaseImageAnimationFactory_7(image, sequenceArray, width, height, 0, 0, animationBehaviorFactory);
    }
    

    function jinit_BaseImageAnimationFactory_7(image, sequenceArray, width, height, dx, dy, animationBehaviorFactory) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_BaseImageAnimationFactory();
        this.animationFactoryInitializationVisitor = ::AnimationFactoryInitializationVisitor().jinit_AnimationFactoryInitializationVisitor_0();
        this.image = image;
        this.animationFactoryInitializationVisitor.width = width;
        this.animationFactoryInitializationVisitor.height = height;
        this.animationBehaviorFactory = animationBehaviorFactory;
        this.sequenceArray = sequenceArray;
        this.animationFactoryInitializationVisitor.dx = dx;
        this.animationFactoryInitializationVisitor.dy = dy;
        return this;
    }
    

    function getInstance_1(instanceId) {
        return ::NullAnimationFactory.getFactoryInstance_0().getInstance_1(instanceId);
    }
    

    function getImage_0() {
        return this.image;
    }
    

    function getSequenceArray_0() {
        return this.sequenceArray;
    }
    

    function setInitialScale_1(scaleProperties) {
        this.scaleProperties = scaleProperties;
        if (this.scaleProperties.shouldScale) {
            this.scaleProperties.scaleWidth = ::jd2i((::jtofloat(::jtofloat(this.animationFactoryInitializationVisitor.width) * this.scaleProperties.scaleX)));
            this.scaleProperties.scaleHeight = ::jd2i((::jtofloat(::jtofloat(this.animationFactoryInitializationVisitor.height) * this.scaleProperties.scaleY)));
        } else {
        }
    }
    

    function getAnimationFactoryInitializationVisitorP_0() {
        return this.animationFactoryInitializationVisitor;
    }
    

    function getScalePropertiesP_0() {
        return this.scaleProperties;
    }
    

    function toString_0() {
        local commonSeps = ::CommonSeps.getInstance_0();
        local commonLabels = ::CommonLabels.getInstance_0();
        local stringBuffer = ::StringMaker().jinit_StringMaker_0();
        stringBuffer.append_1(::JObject.toString_0.call(this));
        stringBuffer.append_1(commonLabels.HEIGHT_LABEL);
        stringBuffer.appendint_1(::jint(this.image.getHeight_0()));
        stringBuffer.append_1(commonSeps.SPACE);
        stringBuffer.append_1(::jcall(this.animationFactoryInitializationVisitor, "toString_0"));
        return ::jcall(stringBuffer, "toString_0");
    }
}


