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
// package org.allbinary.game.combat.damage

::AnimationDamageFloaters <- class(::DamageFloaters) {
    static jclassname = "AnimationDamageFloaters";
    static jpackage = "org.allbinary.game.combat.damage";
    static jinterfaces = " ";
    logUtil = null;
    layerInterface = null;
    animationInterfaceArray = null;
    circularIndexUtil = null;
    dx = 0;
    dy = 0;

    function initFields_AnimationDamageFloaters() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
        ;
        ;
        ;
        ;
    }
    

    function jinit_AnimationDamageFloaters_4(layerInterface, animationInterfaceArray, dx, dy) {
        ::DamageFloaters.jinit_DamageFloaters_0.call(this);
        this.initFields_AnimationDamageFloaters();
        this.animationInterfaceArray = animationInterfaceArray;
        for (local index = ::jint(this.animationInterfaceArray.len() - 1); (index >= 0); index--) {
            this.animationInterfaceArray[index].setFrame_1(::jint(this.animationInterfaceArray[index].getSize_0() - 1));
        }
        this.layerInterface = layerInterface;
        this.circularIndexUtil = ::CircularIndexUtil.createInstance_1(this.animationInterfaceArray.len());
        this.dx = dx;
        this.dy = dy;
        return this;
    }
    

    function add_1(damage) {
        local i = this.circularIndexUtil.getIndex_0();
        this.animationInterfaceArray[i].setFrame_1(0);
        this.circularIndexUtil.next_0();
    }
    

    function paint_1(graphics) {
        try {
            local viewPosition = this.layerInterface.getViewPosition_0();
            local x = viewPosition.getX_0();
            local y = viewPosition.getY_0();
            for (local index = 0; (index < this.animationInterfaceArray.len()); index++) {
                local animationInterface = this.animationInterfaceArray[index];
                if ((animationInterface.getFrame_0() < ::jint(animationInterface.getAnimationSize_0() - 1))) {
                    local delta = ::jint(animationInterface.getFrame_0() * 20);
                    animationInterface.paintXY_3(graphics, ::jint(x + this.dx), ::jint(::jint(y - delta) + this.dy));
                    animationInterface.nextFrame_0();
                }
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            local canvasStrings = ::CanvasStrings.getInstance_0();
            this.logUtil.put_4(commonStrings.EXCEPTION, this, canvasStrings.PAINT, e);
            } else {
                throw jcaught0;
            }
        }
    }
}


