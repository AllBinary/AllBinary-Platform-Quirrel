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
// package org.allbinary.bounds

::RectangleLayerBounds <- class(::LayerBounds) {
    static jclassname = "RectangleLayerBounds";
    static jpackage = "org.allbinary.bounds";
    static jinterfaces = " ";

    function initFields_RectangleLayerBounds() {
    }
    

    function jinit_RectangleLayerBounds_1(rectangle) {
        ::LayerBounds.jinit_LayerBounds_1.call(this, rectangle);
        this.initFields_RectangleLayerBounds();
        return this;
    }
    

    function visit_1(boundsVisitorInterface) {
        if ((boundsVisitorInterface.getX_0() > this.rectangle.getMaxX_0())) {
            boundsVisitorInterface.maxX_0();
        }
        if ((boundsVisitorInterface.getY_0() > this.rectangle.getMaxY_0())) {
            boundsVisitorInterface.maxY_0();
        }
        if ((boundsVisitorInterface.getX_0() < this.rectangle.getPoint_0().getX_0())) {
            boundsVisitorInterface.minX_0();
        }
        if ((boundsVisitorInterface.getY_0() < this.rectangle.getPoint_0().getY_0())) {
            boundsVisitorInterface.minY_0();
        }
    }
}


