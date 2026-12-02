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

::TransformInfoDomNodeView <- class(::TransformInfoDomNode) {
    static jclassname = "TransformInfoDomNodeView";
    static jpackage = "org.allbinary.logic.visual.transform.info";
    static jinterfaces = " DomNodeInterface ";

    function initFields_TransformInfoDomNodeView() {
    }
    

    function jinit_TransformInfoDomNodeView_2(transformInfoInterface, mapping) {
        ::TransformInfoDomNode.jinit_TransformInfoDomNode_2.call(this, transformInfoInterface, mapping);
        this.initFields_TransformInfoDomNodeView();
        return this;
    }
    

    function jinit_TransformInfoDomNodeView_1(transformInfoInterface) {
        ::TransformInfoDomNode.jinit_TransformInfoDomNode_1.call(this, transformInfoInterface);
        this.initFields_TransformInfoDomNodeView();
        return this;
    }
    

    // Quirrel: jinit_TransformInfoDomNodeView_2 (name, mappedName) left out: Java overloads with the same arity and the same body as the jinit_TransformInfoDomNodeView_2 above (Quirrel rejects a duplicate class member)
    

    function jinit_TransformInfoDomNodeView_1(name) {
        ::TransformInfoDomNode.jinit_TransformInfoDomNode_2.call(this, name, null);
        this.initFields_TransformInfoDomNodeView();
        return this;
    }
    

    function toXmlNode_1(document) {
        local transformInfoData = ::TransformInfoData.getInstance_0();
        local subViewNode = document.createElement_1(transformInfoData.NAME);
        local viewNameAttr = document.createAttribute_1(transformInfoData.NAME);
        viewNameAttr.setValue_1(::jcall(this.getTransformInfoInterface_0(), "getName_0"));
        local componentNodeAttributes = subViewNode.getAttributes_0();
        componentNodeAttributes.setNamedItem_1(viewNameAttr);
        if ((this.getMappedName_0() != null)) {
            local mappedNameAttr = document.createAttribute_1(transformInfoData.MAPPED);
            mappedNameAttr.setValue_1(this.getMappedName_0());
            componentNodeAttributes.setNamedItem_1(mappedNameAttr);
        }
        return subViewNode;
    }
}


