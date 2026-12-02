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
// package org.allbinary.graphics.form

::LockablePaintable <- class(::ItemPaintable) {
    static jclassname = "LockablePaintable";
    static jpackage = "org.allbinary.graphics.form";
    static jinterfaces = " ";
    animation = null;
    lockedIndex = 0;

    function initFields_LockablePaintable() {
        this.animation = ::FeaturedAnimationInterfaceFactoryInterfaceFactory.getInstance_0().get_1(::LockedResources.getInstance_0().LOCKED_DEMO_GAME_FEATURE_RESOURCE).getInstance_1(0);
        ;
    }
    

    function jinit_LockablePaintable_1(lockedIndex) {
        ::ItemPaintable.jinit_ItemPaintable_0.call(this);
        this.initFields_LockablePaintable();
        this.lockedIndex = lockedIndex;
        return this;
    }
    

    function paint_4(graphics, currentIndex, x, y) {
        if ((::LockedUtil.getInstance_0().isLocked_0() && (currentIndex >= this.getLockedIndex_0()))) {
            this.getAnimation_0().paintXY_3(graphics, x, y);
        }
    }
    

    function getLockedIndex_0() {
        return this.lockedIndex;
    }
    

    function getAnimation_0() {
        return this.animation;
    }
}


