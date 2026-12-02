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
// package views.admin.workflow

::WorkFlowsView <- class(::HttpStoreComponentView) {
    static jclassname = "WorkFlowsView";
    static jpackage = "views.admin.workflow";
    static jinterfaces = " DomNodeInterface ";
    logUtil = null;
    workFlowsVector = null;

    function initFields_WorkFlowsView() {
        this.logUtil = ::LogUtil.getInstance_0();
        ;
    }
    

    function jinit_WorkFlowsView_1(transformInfoInterface) {
        ::HttpStoreComponentView.jinit_HttpStoreComponentView_1.call(this, transformInfoInterface);
        this.initFields_WorkFlowsView();
        this.workFlowsVector = ::WorkFlowEntityFactory.getInstance_0().create2_0().get_1(this.getWeblisketSession_0().getStoreName_0());
        return this;
    }
    

    function addDomNodeInterfaces_0() {
        this.addDomNodeInterface_1(this);
    }
    

    function view_0() {
        try {
            this.addDomNodeInterfaces_0();
            return ::HttpStoreComponentView.view_0.call(this);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "view()", e);
            }
            throw e;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function toXmlNode_1(document) {
        try {
            local node = document.createElement_1(::WorkFlowData.getInstance_0().WORKFLOWS);
            local size = this.workFlowsVector.size_0();
            for (local index = 0; (index < size); index++) {
                local workFlowInterface = this.workFlowsVector.get_1(index);
            }
            return node;
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().VIEWERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "toXmlNode()", e);
            }
            return null;
            } else {
                throw jcaught1;
            }
        }
    }
}


