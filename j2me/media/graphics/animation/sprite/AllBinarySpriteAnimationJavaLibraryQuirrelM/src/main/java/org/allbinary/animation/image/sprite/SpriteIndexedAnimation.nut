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
// package org.allbinary.animation.image.sprite

::SpriteIndexedAnimation <- class(::IndexedAnimation) {
    static jclassname = "SpriteIndexedAnimation";
    static jpackage = "org.allbinary.animation.image.sprite";
    static jinterfaces = " ColorCompositeInterface ";
    sprite = null;
    image = null;
    basicColorArray = null;

    function initFields_SpriteIndexedAnimation() {
        ;
        ;
        ;
    }
    

    function jinit_SpriteIndexedAnimation_4(sprite, image, basicColorArray, animationBehavior) {
        ::IndexedAnimation.jinit_IndexedAnimation_1.call(this, animationBehavior);
        this.initFields_SpriteIndexedAnimation();
        this.sprite = sprite;
        this.image = image;
        this.basicColorArray = basicColorArray;
        if (((this.basicColorArray.len() != 0) && (this.getSize_0() != this.basicColorArray.len()))) {
            throw ::Exception().jinit_Exception_1(::jcall(::StringMaker().jinit_StringMaker_0().append_1(::CommonLabels.getInstance_0().TOTAL_LABEL).appendint_1(this.getSize_0()).append_1("!=").appendint_1(this.basicColorArray.len()), "toString_0"));
        }
        return this;
    }
    

    function getAnimationSize_0() {
        return this.getSize_0();
    }
    

    function setBasicColorP_1(basicColor) {
        for (local index = 0; (index < this.basicColorArray.len()); index++) {
            if ((basicColor == this.basicColorArray[index])) {
                this.setFrame_1(index);
                break;
            }
        }
    }
    

    function getBasicColorP_0() {
        if ((this.basicColorArray.len() < this.getFrame_0())) {
            return this.basicColorArray[this.getFrame_0()];
        } else {
            return ::BasicColorFactory.getInstance_0().WHITE;
        }
    }
    

    function paintFrame_4(graphics, frame, x, y) {
        this.setFrame_1(frame);
        this.sprite.setPosition_2(x, y);
        this.sprite.paint_1(graphics);
    }
    

    function paintXY_3(graphics, x, y) {
        this.sprite.setPosition_2(x, y);
        this.sprite.paint_1(graphics);
    }
    

    function paint_1(graphics) {
        this.sprite.paint_1(graphics);
    }
    

    function nextFrame_0() {
        this.sprite.nextFrame_0();
    }
    

    function previousFrame_0() {
        this.sprite.prevFrame_0();
    }
    

    function getSize_0() {
        return this.sprite.getRawFrameCount_0();
    }
    

    function setFrame_1(frame) {
        this.sprite.setFrame_1(frame);
    }
    

    function getFrame_0() {
        return this.sprite.getFrame_0();
    }
    

    function isLastFrame_0() {
        if ((this.sprite.getFrame_0() == ::jint(this.getSize_0() - 1))) {
            return true;
        } else {
            return false;
        }
    }
    

    function getLastFrame_0() {
        return this.getSize_0();
    }
    

    function setSequence_1(sequence) {
    }
    

    function getSequence_0() {
        return ::PrimitiveIntUtil.getArrayInstance_0();
    }
    

    function close_0() {
    }
    

    function finalize_0() {
    }
}


