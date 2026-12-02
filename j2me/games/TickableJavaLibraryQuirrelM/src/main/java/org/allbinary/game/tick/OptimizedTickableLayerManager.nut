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
// package org.allbinary.game.tick

::OptimizedTickableLayerManager <- class(::LayerManager) {
    static jclassname = "OptimizedTickableLayerManager";
    static jpackage = "org.allbinary.game.tick";
    static jinterfaces = " ";

    function initFields_OptimizedTickableLayerManager() {
    }
    

    function jinit_OptimizedTickableLayerManager_0() {
        ::LayerManager.jinit_LayerManager_1.call(this, ::LayerManagerNoDebug.getInstance_0());
        this.initFields_OptimizedTickableLayerManager();
        return this;
    }
}


