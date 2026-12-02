/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2007 AllBinary 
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
// package org.allbinary.input.motion.button

::TouchButtonsListBuilder <- class(::BaseTouchInput) {
    static jclassname = "TouchButtonsListBuilder";
    static jpackage = "org.allbinary.input.motion.button";
    static jinterfaces = " ";
    baseTouchInputList = null;

    function initFields_TouchButtonsListBuilder() {
        this.baseTouchInputList = ::BasicArrayListD().jinit_BasicArrayListD_0();
    }

    function jinit_TouchButtonsListBuilder_0() {
        ::BaseTouchInput.jinit_BaseTouchInput_0.call(this);
        this.initFields_TouchButtonsListBuilder();
        return this;
    }
    

    function addList_1(list) {
        local size = this.baseTouchInputList.size_0();
        local baseTouchInput = null;
        for (local index = 0; (index < size); index++) {
            baseTouchInput = this.baseTouchInputList.get_1(index);
            list.addAllList_1(baseTouchInput.getList_0());
        }
    }
    

    function add_1(baseTouchInput) {
        this.baseTouchInputList.add_1(baseTouchInput);
    }
}


