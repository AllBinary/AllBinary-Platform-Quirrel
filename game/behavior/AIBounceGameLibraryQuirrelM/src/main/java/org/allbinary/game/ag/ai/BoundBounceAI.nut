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
// package org.allbinary.game.ag.ai

::BoundBounceAI <- class(::BasicAI) {
    static jclassname = "BoundBounceAI";
    static jpackage = "org.allbinary.game.ag.ai";
    static jinterfaces = " ";
    currentRelativeAngle = 0;
    layerBounds = null;
    boundsVisitorInterface = null;

    function initFields_BoundBounceAI() {
        this.currentRelativeAngle = 0;
        ;
        ;
    }
    

    function jinit_BoundBounceAI_4(ownerLayerInterface, gameInput, layerBounds, boundsVisitorInterface) {
        ::BasicAI.jinit_BasicAI_2.call(this, ownerLayerInterface, gameInput);
        this.initFields_BoundBounceAI();
        this.layerBounds = layerBounds;
        this.boundsVisitorInterface = boundsVisitorInterface;
        return this;
    }
    

    function paint_1(graphics) {
        local rectange = this.layerBounds.getRectangleP_0();
        graphics.drawRect_4(rectange.getPoint_0().getX_0(), rectange.getPoint_0().getY_0(), rectange.getWidth_0(), rectange.getHeight_0());
    }
    

    function processAI_1(allBinaryLayerManager) {
        this.layerBounds.visit_1(this.boundsVisitorInterface);
    }
}


