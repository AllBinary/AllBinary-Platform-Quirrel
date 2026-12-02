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
// package org.allbinary.game.ag.layer.pickup.life

::LifeLayer <- class(::AllBinaryLayer) {
    static jclassname = "LifeLayer";
    static jpackage = "org.allbinary.game.ag.layer.pickup.life";
    static jinterfaces = " LifeVisitorInterface ";

    function initFields_LifeLayer() {
    }
    

    function jinit_LifeLayer_0() {
        ::AllBinaryLayer.jinit_AllBinaryLayer_3.call(this, ::StringUtil.getInstance_0().EMPTY_STRING, ::Rectangle().jinit_Rectangle_3(::PointFactory.getInstance_0().ZERO_ZERO, 0, 0), ::ViewPosition.getInstanceD_0());
        this.initFields_LifeLayer();
        return this;
    }
    

    function paint_1(graphics) {
    }
    

    function visit_1(lifeInterface) {
        lifeInterface.add_1(::jshort(1));
    }
}


