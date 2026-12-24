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
// package org.allbinary.media.graphics.geography.map.drop

::NullDropCellPositionGenerator <- class(::BaseDropCellPositionGenerator) {
    static jclassname = "NullDropCellPositionGenerator";
    static jpackage = "org.allbinary.media.graphics.geography.map.drop";
    static jinterfaces = " ";
    static jclinitstate = [0, "NullDropCellPositionGenerator"];

    function initFields_NullDropCellPositionGenerator() {
    }

    function jinit_NullDropCellPositionGenerator_0() {
        if (::NullDropCellPositionGenerator.jclinitstate[0] != 3) ::jclinit(::NullDropCellPositionGenerator);
        ::BaseDropCellPositionGenerator.jinit_BaseDropCellPositionGenerator_0.call(this);
        this.initFields_NullDropCellPositionGenerator();
        return this;
    }
    function staticGet_instance() {
        if (::NullDropCellPositionGenerator.jclinitstate[0] != 3) {
            ::jclinit(::NullDropCellPositionGenerator);
            if (!("NullDropCellPositionGenerator.instance" in ::jstatic)) {
                ::jstatic["NullDropCellPositionGenerator.instance"] <- null;
                ::jstatic["NullDropCellPositionGenerator.instance"] <- ::NullDropCellPositionGenerator().jinit_NullDropCellPositionGenerator_0();
            }
        }
        return ::jstatic["NullDropCellPositionGenerator.instance"];
    }
    function staticSet_instance(value) {
        if (::NullDropCellPositionGenerator.jclinitstate[0] != 3) ::jclinit(::NullDropCellPositionGenerator);
        ::jstatic["NullDropCellPositionGenerator.instance"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::NullDropCellPositionGenerator, ["instance"]);
    }
    

    function getInstance_0() {
        return ::NullDropCellPositionGenerator.staticGet_instance();
    }
}


