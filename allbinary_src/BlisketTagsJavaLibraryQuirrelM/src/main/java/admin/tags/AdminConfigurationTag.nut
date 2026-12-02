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
// package admin.tags

::AdminConfigurationTag <- class(::TableTag) {
    static jclassname = "AdminConfigurationTag";
    static jpackage = "admin.tags";
    static jinterfaces = " ";

    function initFields_AdminConfigurationTag() {
    }
    

    function jinit_AdminConfigurationTag_0() {
        ::TableTag.jinit_TableTag_0.call(this);
        this.initFields_AdminConfigurationTag();
        this.setTagHelperFactory_1(::AdminConfigurationHelperFactory().jinit_AdminConfigurationHelperFactory_0());
        this.setTagRequestHelperFactory_1(::AdminConfigurationRequestHelperFactory().jinit_AdminConfigurationRequestHelperFactory_0());
        return this;
    }
}


