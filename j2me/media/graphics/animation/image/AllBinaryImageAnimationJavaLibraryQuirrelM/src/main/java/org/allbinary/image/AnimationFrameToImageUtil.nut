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
// package org.allbinary.image

::AnimationFrameToImageUtil <- class(::JObject) {
    static jclassname = "AnimationFrameToImageUtil";
    static jpackage = "org.allbinary.image";
    static jinterfaces = " ";
    static jclinitstate = [0, "AnimationFrameToImageUtil"];

    function initFields_AnimationFrameToImageUtil() {
    }

    function jinit_AnimationFrameToImageUtil_0() {
        if (::AnimationFrameToImageUtil.jclinitstate[0] != 3) ::jclinit(::AnimationFrameToImageUtil);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AnimationFrameToImageUtil();
        return this;
    }
    function staticGet_instance() {
        if (::AnimationFrameToImageUtil.jclinitstate[0] != 3) {
            ::jclinit(::AnimationFrameToImageUtil);
            if (!("AnimationFrameToImageUtil.instance" in ::jstatic)) {
                ::jstatic["AnimationFrameToImageUtil.instance"] <- null;
                ::jstatic["AnimationFrameToImageUtil.instance"] <- ::AnimationFrameToImageUtil().jinit_AnimationFrameToImageUtil_0();
            }
        }
        return ::jstatic["AnimationFrameToImageUtil.instance"];
    }
    function staticSet_instance(value) {
        if (::AnimationFrameToImageUtil.jclinitstate[0] != 3) ::jclinit(::AnimationFrameToImageUtil);
        ::jstatic["AnimationFrameToImageUtil.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::AnimationFrameToImageUtil, ["instance"]);
    }
    

    function getInstance_0() {
        return ::AnimationFrameToImageUtil.staticGet_instance();
    }
    

    function getInstanceTranslate_3(width, height, animationInterface) {
        local image = ::GameFeatureImageCacheFactory.getInstance_0().get_3(::jcall(::jgetclass(::AnimationFrameToImageUtil.staticGet_instance()), "getName_0"), (((::jint(width * 3)) >> (1 & 31))), (((::jint(height * 3)) >> (1 & 31))));
        local graphics = image.getGraphics_0();
        local tranlateX = ((width >> (2 & 31)));
        local tranlateY = ((height >> (2 & 31)));
        graphics.translate_2(tranlateX, tranlateY);
        animationInterface.paintXY_3(graphics, 0, 0);
        graphics.translate_2(::jint(-tranlateX), ::jint(-tranlateY));
        return image;
    }
    

    function getInstanceWH_3(width, height, animationInterface) {
        local image = ::GameFeatureImageCacheFactory.getInstance_0().get_3(::jcall(::jgetclass(::AnimationFrameToImageUtil.staticGet_instance()), "getName_0"), width, height);
        local graphics = image.getGraphics_0();
        animationInterface.paintXY_3(graphics, 0, 0);
        return image;
    }
}


