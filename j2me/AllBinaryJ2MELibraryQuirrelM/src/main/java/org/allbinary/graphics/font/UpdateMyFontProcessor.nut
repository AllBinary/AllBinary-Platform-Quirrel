/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2025 AllBinary 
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
// package org.allbinary.graphics.font

::UpdateMyFontProcessor <- class(::MyFontProcessor) {
    static jclassname = "UpdateMyFontProcessor";
    static jpackage = "org.allbinary.graphics.font";
    static jinterfaces = " ";
    updateMeasurementProcessor = null;

    function initFields_UpdateMyFontProcessor() {
        ;
    }
    

    function jinit_UpdateMyFontProcessor_1(keyValueDrawCharArray) {
        ::MyFontProcessor.jinit_MyFontProcessor_0.call(this);
        this.initFields_UpdateMyFontProcessor();
        this.updateMeasurementProcessor = keyValueDrawCharArray;
        return this;
    }
    

    function process_1(graphics) {
        this.updateMeasurementProcessor.updateMeasurement_1(graphics);
    }
}


