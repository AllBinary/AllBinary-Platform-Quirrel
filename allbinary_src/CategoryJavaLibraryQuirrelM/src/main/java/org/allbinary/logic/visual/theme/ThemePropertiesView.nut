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
// package org.allbinary.logic.visual.theme

::ThemePropertiesView <- class(::JObject) {
    static jclassname = "ThemePropertiesView";
    static jpackage = "org.allbinary.logic.visual.theme";
    static jinterfaces = " DomNodeInterface ";
    themeInterface = null;

    function initFields_ThemePropertiesView() {
        ;
    }
    

    function jinit_ThemePropertiesView_1(themeInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ThemePropertiesView();
        this.themeInterface = themeInterface;
        return this;
    }
    

    function toXmlNode_1(document) {
        local node = ::ModDomHelper.createNameValueNodes_3(document, ::ThemeData.getInstance_0().NAME, this.themeInterface.toHashMap_0());
        return node;
    }
}


