/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2006 AllBinary 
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
// package org.allbinary.game.layer

::AdvancedRTSLayerFormFactory <- class(::RTSLayerFormFactory) {
    static jclassname = "AdvancedRTSLayerFormFactory";
    static jpackage = "org.allbinary.game.layer";
    static jinterfaces = " ";
    logUtil = null;
    scrollSelectionForm = null;

    function initFields_AdvancedRTSLayerFormFactory() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
    }
    

    function jinit_AdvancedRTSLayerFormFactory_2(label, itemArrayFactoryInterface) {
        ::RTSLayerFormFactory.jinit_RTSLayerFormFactory_0.call(this);
        this.initFields_AdvancedRTSLayerFormFactory();
        local scrollSelectionForm = ::ScrollSelectionForm.getNullScrollSelectionForm_0();
        try {
            local items = itemArrayFactoryInterface.getItems_0();
            scrollSelectionForm = ::RTSScrollSelectionFormFactory.getInstance_2(label, items);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            local commonStrings = ::CommonStrings.getInstance_0();
            this.logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.CONSTRUCTOR, e);
            } else {
                throw jcaught0;
            }
        }
        this.scrollSelectionForm = scrollSelectionForm;
        return this;
    }
    

    function getInstance_1(rtsLayer) {
        return this.scrollSelectionForm;
    }
}


