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
// package org.allbinary.util

::ImmutableBasicArrayList <- class(::BasicArrayListS) {
    static jclassname = "ImmutableBasicArrayList";
    static jpackage = "org.allbinary.util";
    static jinterfaces = " ";
    name = null;

    function initFields_ImmutableBasicArrayList() {
        ;
    }
    

    function jinit_ImmutableBasicArrayList_2(name, size) {
        ::BasicArrayListS.jinit_BasicArrayListS_1.call(this, size);
        this.initFields_ImmutableBasicArrayList();
        this.name = name;
        return this;
    }
    

    function add_1(e) {
        ::ForcedLogUtil.log_2(this.name, this);
        return true;
    }
    

    function addAt_2(index, element) {
        ::ForcedLogUtil.log_2(this.name, this);
    }
    

    function toString_0() {
        return this.name;
    }
}


