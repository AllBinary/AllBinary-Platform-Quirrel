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
// package org.allbinary.image

::IndexedAnimationToImageArrayUtil <- class(::JObject) {
    static jclassname = "IndexedAnimationToImageArrayUtil";
    static jpackage = "org.allbinary.image";
    static jinterfaces = " ";

    function initFields_IndexedAnimationToImageArrayUtil() {
    }

    function jinit_IndexedAnimationToImageArrayUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_IndexedAnimationToImageArrayUtil();
        return this;
    }
    

    function getInstance_3(width, height, sequentialAnimationInterface) {
        local size = sequentialAnimationInterface.getAnimationSize_0();
        local imageArray = ::jnewarray(size, null);
        for (local index = 0; (index < size); index++) {
            sequentialAnimationInterface.setFrame_1(index);
            imageArray[index] = ::AnimationFrameToImageUtil.getInstance_0().getInstanceWH_3(width, height, sequentialAnimationInterface);
        }
        return imageArray;
    }
}


