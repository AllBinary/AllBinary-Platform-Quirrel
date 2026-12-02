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
// package org.allbinary.graphics.pipeline

::RandomTranslation <- class(::JObject) {
    static jclassname = "RandomTranslation";
    static jpackage = "org.allbinary.graphics.pipeline";
    static jinterfaces = " ";

    function initFields_RandomTranslation() {
    }

    function jinit_RandomTranslation_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_RandomTranslation();
        return this;
    }
    

    function getInstance_2(vector, howMuch) {
        local myRandomFactory = ::MyRandomFactory.getInstance_0();
        local x = ::jint(-myRandomFactory.getNextInt_1(howMuch));
        local y = myRandomFactory.getNextInt_1(howMuch);
        local graphicsPipe = ::BasicGraphicsPipeline().jinit_BasicGraphicsPipeline_1(vector);
        graphicsPipe.createMatrix_0();
        graphicsPipe.translate_2(x, y);
        return graphicsPipe.getMatrix_0();
    }
}


