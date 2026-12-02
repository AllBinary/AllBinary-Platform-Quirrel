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
// package org.allbinary.game.ag.layer.pickup.health

::HealLayer <- class(::AllBinaryLayer) {
    static jclassname = "HealLayer";
    static jpackage = "org.allbinary.game.ag.layer.pickup.health";
    static jinterfaces = " HealthVisitorInterface ";

    function initFields_HealLayer() {
    }
    

    function jinit_HealLayer_0() {
        ::AllBinaryLayer.jinit_AllBinaryLayer_3.call(this, ::StringUtil.getInstance_0().EMPTY_STRING, ::Rectangle().jinit_Rectangle_3(::PointFactory.getInstance_0().ZERO_ZERO, 0, 0), ::ViewPosition.getInstanceD_0());
        this.initFields_HealLayer();
        return this;
    }
    

    function paint_1(graphics) {
    }
    

    function visit_1(healthInterface) {
        if (healthInterface.isAlive_0()) {
            healthInterface.healMax_0();
        } else {
            this.logUtil.putF_3("Heal attempt on dead: Does not currently occur", this, "visit");
        }
    }
}


