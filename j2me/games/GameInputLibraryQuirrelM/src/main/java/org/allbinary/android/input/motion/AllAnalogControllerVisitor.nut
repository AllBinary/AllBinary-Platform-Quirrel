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
// package org.allbinary.android.input.motion

::AllAnalogControllerVisitor <- class(::AnalogControllerVisitor) {
    static jclassname = "AllAnalogControllerVisitor";
    static jpackage = "org.allbinary.android.input.motion";
    static jinterfaces = " ";

    function initFields_AllAnalogControllerVisitor() {
    }

    function jinit_AllAnalogControllerVisitor_0() {
        ::AnalogControllerVisitor.jinit_AnalogControllerVisitor_0.call(this);
        this.initFields_AllAnalogControllerVisitor();
        return this;
    }
    

    function process_2(allbinaryLayerManager, analogLocationInputProcessor) {
        local analogLocationInputList = ::AnalogLocationInputFactory.getInstance_0().getList_0();
        local analogLocationInput = null;
        for (local index = ::jint(analogLocationInputList.size_0() - 1); (index >= 0); index--) {
            analogLocationInput = analogLocationInputList.get_1(index);
            analogLocationInputProcessor.process_2(allbinaryLayerManager, analogLocationInput);
        }
    }
}


