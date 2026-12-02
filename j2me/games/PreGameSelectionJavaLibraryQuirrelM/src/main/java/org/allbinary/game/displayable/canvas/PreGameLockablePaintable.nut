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
// package org.allbinary.game.displayable.canvas

::PreGameLockablePaintable <- class(::LockablePaintable) {
    static jclassname = "PreGameLockablePaintable";
    static jpackage = "org.allbinary.game.displayable.canvas";
    static jinterfaces = " ";
    halfWidth = 0;
    paintableForm = null;

    function initFields_PreGameLockablePaintable() {
        ;
        ;
    }
    

    function jinit_PreGameLockablePaintable_2(paintableForm, lockedIndex) {
        ::LockablePaintable.jinit_LockablePaintable_1.call(this, lockedIndex);
        this.initFields_PreGameLockablePaintable();
        this.paintableForm = paintableForm;
        this.halfWidth = ::jint(::GameFeatureImageCacheFactory.getInstance_0().getWithKey_1(::LockedResources.getInstance_0().LOCKED_DEMO_GAME_FEATURE_RESOURCE).getWidth_0() / 2);
        return this;
    }
    

    function paint_4(graphics, currentIndex, x, y) {
        if ((::LockedUtil.getInstance_0().isLocked_0() && (this.getPaintableForm_0().getSelectedIndex_0() >= this.getLockedIndex_0()))) {
            this.getAnimation_0().paintXY_3(graphics, ::jint(this.getPaintableForm_0().getDx_0() - this.halfWidth), ::jint(this.getPaintableForm_0().getDy_0() + 34));
        }
    }
    

    function getPaintableForm_0() {
        return this.paintableForm;
    }
}


