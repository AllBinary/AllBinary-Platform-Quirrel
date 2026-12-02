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
// package tags

::CustomTagSupport <- class(::TagSupport) {
    static jclassname = "CustomTagSupport";
    static jpackage = "tags";
    static jinterfaces = " ";
    commonStrings = null;
    tagStrings = null;

    function initFields_CustomTagSupport() {
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.tagStrings = ::TagStrings.getInstance_0();
    }

    function jinit_CustomTagSupport_0() {
        ::TagSupport.jinit_TagSupport_0.call(this);
        this.initFields_CustomTagSupport();
        return this;
    }
}


