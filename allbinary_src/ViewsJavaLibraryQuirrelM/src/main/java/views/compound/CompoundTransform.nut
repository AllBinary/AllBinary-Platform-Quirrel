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
// package views.compound

::CompoundTransform <- class(::AbTransformer) {
    static jclassname = "CompoundTransform";
    static jpackage = "views.compound";
    static jinterfaces = " ";
    logUtil = null;
    abeClientInformation = null;

    function initFields_CompoundTransform() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.abeClientInformation = ::ServiceClientInformationInterfaceFactory.getInstance_0();
    }
    

    function jinit_CompoundTransform_1(transformInfoInterface) {
        ::AbTransformer.jinit_AbTransformer_1.call(this, transformInfoInterface);
        this.initFields_CompoundTransform();
        this.setURIResolver_1(::StoreUriResolver().jinit_StoreUriResolver_2(this.getTransformInfoInterface_0(), this.getURIResolver_0()));
        local objectConfig = ::CompoundContextTransformInfoObjectConfig().jinit_CompoundContextTransformInfoObjectConfig_3(this.abeClientInformation, this.getTransformInfoInterface_0(), this.getTransformInfoInterface_0().getObjectConfigInterface_0().toXmlDoc_0());
        if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEW)) {
            this.logUtil.putF_3(("\nObjectConfig: \n" + ::jcall(objectConfig, "toString_0")), this, this.commonStrings.CONSTRUCTOR);
        }
        local templateInputStream = objectConfig.createInputStream_0();
        this.setInputStream_1(templateInputStream);
        return this;
    }
}


