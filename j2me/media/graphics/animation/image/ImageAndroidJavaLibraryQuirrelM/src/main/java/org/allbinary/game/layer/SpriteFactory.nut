/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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

::SpriteFactory <- class(::JObject) {
    static jclassname = "SpriteFactory";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " SpriteFactoryInterface ";
    static jclinitstate = [0, "SpriteFactory"];
    logUtil = null;

    function initFields_SpriteFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
    }

    function jinit_SpriteFactory_0() {
        if (::SpriteFactory.jclinitstate[0] != 3) ::jclinit(::SpriteFactory);
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_SpriteFactory();
        return this;
    }
    function staticGet_instance() {
        if (::SpriteFactory.jclinitstate[0] != 3) {
            ::jclinit(::SpriteFactory);
            if (!("SpriteFactory.instance" in ::jstatic)) {
                ::jstatic["SpriteFactory.instance"] <- null;
                ::jstatic["SpriteFactory.instance"] <- ::SpriteFactory().jinit_SpriteFactory_0();
            }
        }
        return ::jstatic["SpriteFactory.instance"];
    }
    function staticSet_instance(value) {
        if (::SpriteFactory.jclinitstate[0] != 3) ::jclinit(::SpriteFactory);
        ::jstatic["SpriteFactory.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::SpriteFactory, ["instance"]);
    }
    

    function getInstance_0() {
        return ::SpriteFactory.staticGet_instance();
    }
    

    function createSprite_3(image, frameWidth, frameHeight) {
        return ::Sprite().jinit_Sprite_5(image, frameWidth, frameHeight, ::jint(image.getWidth_0() / frameWidth), ::jint(image.getHeight_0() / frameHeight));
    }
}


