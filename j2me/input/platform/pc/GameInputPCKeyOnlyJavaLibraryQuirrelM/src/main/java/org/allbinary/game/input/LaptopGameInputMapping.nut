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
// package org.allbinary.game.input

::LaptopGameInputMapping <- class(::PCGameInputMapping) {
    static jclassname = "LaptopGameInputMapping";
    static jpackage = "org.allbinary.game.input";
    static jinterfaces = " ";

    function initFields_LaptopGameInputMapping() {
    }

    function jinit_LaptopGameInputMapping_0() {
        ::PCGameInputMapping.jinit_PCGameInputMapping_0.call(this);
        this.initFields_LaptopGameInputMapping();
        return this;
    }
    

    function getDefault_0() {
        return ::LaptopDefaultGameInputMapping().jinit_LaptopDefaultGameInputMapping_0().getInputMapping_0();
    }
}


