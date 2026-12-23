/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2003 AllBinary 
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
// package org.allbinary.game.layer.item

::LayerInterfaceFactoryImageItem <- class(::ABCustomImageItem) {
    static jclassname = "LayerInterfaceFactoryImageItem";
    static jpackage = "org.allbinary.game.layer.item";
    static jinterfaces = " ";
    animationArray = null;
    layerInterfaceFactoryInterface = null;

    function initFields_LayerInterfaceFactoryImageItem() {
        ;
        ;
    }
    

    function jinit_LayerInterfaceFactoryImageItem_7(label, img, layout, altText, basicColor, animationArray, layerInterfaceFactoryInterface) {
        ::ABCustomImageItem.jinit_ABCustomImageItem_6.call(this, label, img, layout, altText, basicColor, 0);
        this.initFields_LayerInterfaceFactoryImageItem();
        this.animationArray = animationArray;
        this.layerInterfaceFactoryInterface = layerInterfaceFactoryInterface;
        return this;
    }
    

    function getLayerInterfaceFactoryInterface_0() {
        return this.layerInterfaceFactoryInterface;
    }
    

    function paintXY_3(graphics, x, y) {
        ::ABCustomImageItem.paintXY_3.call(this, graphics, x, y);
        for (local index = this.animationArray.len(); ((--index == -2147483649 ? (index += 4294967296) : index) >= 0); ) {
            this.animationArray[index].paintXY_3(graphics, x, y);
        }
    }
}


