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
// package org.allbinary.graphics.paint

::AnimationCompositePaintable <- class(::InitUpdatePaintable) {
    static jclassname = "AnimationCompositePaintable";
    static jpackage = "org.allbinary.graphics.paint";
    static jinterfaces = " ";
    animationInterface = null;

    function initFields_AnimationCompositePaintable() {
        ;
    }
    

    function jinit_AnimationCompositePaintable_1(animationInterface) {
        ::InitUpdatePaintable.jinit_InitUpdatePaintable_0.call(this);
        this.initFields_AnimationCompositePaintable();
        this.animationInterface = animationInterface;
        return this;
    }
    

    function paint_1(graphics) {
        this.animationInterface.paintXY_3(graphics, 0, 0);
    }
    

    function paintThreed_1(graphics) {
        this.animationInterface.paintThreedXYZ_4(graphics, 0, 0, 0);
    }
}


