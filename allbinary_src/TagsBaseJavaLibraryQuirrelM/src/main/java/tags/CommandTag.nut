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
// package tags

::CommandTag <- class(::CustomTagSupport) {
    static jclassname = "CommandTag";
    static jpackage = "tags";
    static jinterfaces = " ";
    tagStrings = null;
    command = null;

    function initFields_CommandTag() {
        this.tagStrings = ::TagStrings.getInstance_0();
        this.command = null;
    }
    

    function jinit_CommandTag_0() {
        ::CustomTagSupport.jinit_CustomTagSupport_0.call(this);
        this.initFields_CommandTag();
        return this;
    }
    

    function setCommand_1(command) {
        this.command = command;
    }
    

    function getCommand_0() {
        return this.command;
    }
}


