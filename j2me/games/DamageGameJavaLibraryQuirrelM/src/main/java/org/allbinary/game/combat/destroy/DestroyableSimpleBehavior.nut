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
// package org.allbinary.game.combat.destroy

::DestroyableSimpleBehavior <- class(::DestroyableBaseBehavior) {
    static jclassname = "DestroyableSimpleBehavior";
    static jpackage = "org.allbinary.game.combat.destroy";
    static jinterfaces = " ";
    ownerLayer = null;
    destroyed = false;

    function initFields_DestroyableSimpleBehavior() {
        ;
        this.destroyed = false;
    }
    

    function jinit_DestroyableSimpleBehavior_1(ownerLayer) {
        ::DestroyableBaseBehavior.jinit_DestroyableBaseBehavior_0.call(this);
        this.initFields_DestroyableSimpleBehavior();
        this.ownerLayer = ownerLayer;
        return this;
    }
    

    function isDestroyed_0() {
        return this.destroyed;
    }
    

    function setDestroyed_1(destroyed) {
        this.destroyed = destroyed;
        if (this.isDestroyed_0()) {
            ::DestroyedLayerProcessor.getInstance_0().add_1(this.ownerLayer);
        }
    }
}


