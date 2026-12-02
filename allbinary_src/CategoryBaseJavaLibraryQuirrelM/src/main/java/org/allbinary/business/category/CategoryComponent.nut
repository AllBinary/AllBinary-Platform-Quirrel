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
// package org.allbinary.business.category

::CategoryComponent <- class(::CategoryView) {
    static jclassname = "CategoryComponent";
    static jpackage = "org.allbinary.business.category";
    static jinterfaces = " TransformInterface ";
    NO_TYPE = 0;

    function initFields_CategoryComponent() {
        this.NO_TYPE = 0;
    }
    

    function jinit_CategoryComponent_1(categoryInterface) {
        ::CategoryView.jinit_CategoryView_1.call(this, categoryInterface);
        this.initFields_CategoryComponent();
        return this;
    }
    

    function getTypeId_0() {
        return this.NO_TYPE;
    }
    

    function getTransformDocumentInterface_0() {
        return null;
    }
    

    function getTransformInfoInterface_0() {
        return null;
    }
    

    function setTransformDocumentInterface_1(viewDocumentInterface) {
    }
    

    function toXmlDoc_0() {
        local document = ::DomDocumentHelper.create_0();
        document.appendChild_1(::CategoryView().jinit_CategoryView_1(this.getCategoryInterface_0()).toXmlNode_1(document));
        return document;
    }
    

    function view_0() {
        return null;
    }
}


