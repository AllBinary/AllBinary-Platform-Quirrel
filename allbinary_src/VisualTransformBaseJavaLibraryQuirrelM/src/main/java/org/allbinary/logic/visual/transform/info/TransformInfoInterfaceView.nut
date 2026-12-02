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
// package org.allbinary.logic.visual.transform.info

::TransformInfoInterfaceView <- class(::JObject) {
    static jclassname = "TransformInfoInterfaceView";
    static jpackage = "org.allbinary.logic.visual.transform.info";
    static jinterfaces = " DomNodeInterface ";
    transformInfoInterface = null;

    function initFields_TransformInfoInterfaceView() {
        ;
    }
    

    function jinit_TransformInfoInterfaceView_1(transformInfoInterface) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_TransformInfoInterfaceView();
        this.transformInfoInterface = transformInfoInterface;
        return this;
    }
    

    function toXmlNode_1(document) {
        return ::ModDomHelper.createNameValueNodes_3(document, ::TransformInfoData.getInstance_0().NAME, this.transformInfoInterface.toHashMap_0());
    }
}


