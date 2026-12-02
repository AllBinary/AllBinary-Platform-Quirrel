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
// package views.generic.user

::UsersView <- class(::HttpStoreComponentView) {
    static jclassname = "UsersView";
    static jpackage = "views.generic.user";
    static jinterfaces = " DomNodeInterface ";
    logUtil = null;
    userVector = null;

    function initFields_UsersView() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.userVector = null;
    }
    

    function jinit_UsersView_1(transformInfoInterface) {
        ::HttpStoreComponentView.jinit_HttpStoreComponentView_1.call(this, transformInfoInterface);
        this.initFields_UsersView();
        return this;
    }
    

    function toXmlNode_1(document) {
        try {
            local usersNode = document.createElement_1(::UsersData.staticGet_NAME());
            local size = this.userVector.size_0();
            for (local index = 0; (index < size); index++) {
                local userInterface = this.userVector.get_1(index);
                if ((userInterface != null)) {
                    local node = ::UserDomNode().jinit_UserDomNode_1(userInterface).toXmlNode_1(document);
                    usersNode.appendChild_1(node);
                } else {
                    this.logUtil.putF_3("UserHelper", this, "toXmlNode");
                }
            }
            return usersNode;
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().XSLLOGGINGERROR)) {
                this.logUtil.put_4(this.commonStrings.FAILURE, this, "toXmlNode", e);
            }
            return null;
            } else {
                throw jcaught0;
            }
        }
    }
    

    function addDomNodeInterfaces_0() {
        this.addDomNodeInterface_1(this);
    }
    

    function view_0() {
        try {
            this.addDomNodeInterfaces_0();
            return ::HttpStoreComponentView.view_0.call(this);
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            if (::jcall(::LogConfigTypes.staticGet_LOGGING(), "contains_1", ::LogConfigTypeFactory.getInstance_0().TAGHELPERERROR)) {
                this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "view()", e);
            }
            throw e;
            } else {
                throw jcaught1;
            }
        }
    }
}


