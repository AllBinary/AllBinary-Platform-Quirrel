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
// package org.allbinary.game.layer.geographic.map

::ImageMiniMapLayer <- class(::MiniMapLayer) {
    static jclassname = "ImageMiniMapLayer";
    static jpackage = "org.allbinary.game.layer.geographic.map";
    static jinterfaces = " ";
    image = null;
    anchor = 0;

    function initFields_ImageMiniMapLayer() {
        this.image = ::NullImage.staticGet_NULL_IMAGE();
        this.anchor = ::Anchor.staticGet_TOP_LEFT();
    }
    

    function jinit_ImageMiniMapLayer_2(geographicMapInterface, viewPosition) {
        ::MiniMapLayer.jinit_MiniMapLayer_2.call(this, geographicMapInterface, viewPosition);
        this.initFields_ImageMiniMapLayer();
        return this;
    }
    

    function init_0() {
        local aWidth = this.allBinaryTiledLayer.getWidth_0();
        local aHeight = this.allBinaryTiledLayer.getHeight_0();
        this.image = ::PaintableToImageUtil.getImage_3(this.allBinaryTiledLayer, aWidth, aHeight);
    }
    

    function paint_1(graphics) {
        graphics.drawImage_4(this.image, this.x, this.y, this.anchor);
        this.paintDots_1(graphics);
    }
}


