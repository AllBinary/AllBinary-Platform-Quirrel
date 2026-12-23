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
// package org.allbinary.data.tree.dom.document

::DocumentToNode <- class(::JObject) {
    static jclassname = "DocumentToNode";
    static jpackage = "org.allbinary.data.tree.dom.document";
    static jinterfaces = " ";

    function initFields_DocumentToNode() {
    }
    function staticGet_XMLROOT() {
        if (!("DocumentToNode.XMLROOT" in ::jstatic)) {
            ::jstatic["DocumentToNode.XMLROOT"] <- null;
            ::jstatic["DocumentToNode.XMLROOT"] <- "<?xml version=\"1.0\" encoding=\"UTF-8\"?>";
        }
        return ::jstatic["DocumentToNode.XMLROOT"];
    }
    function staticSet_XMLROOT(value) {
        ::jstatic["DocumentToNode.XMLROOT"] <- value;
        return value;
    };
    function staticGet_XMLROOTSTART() {
        if (!("DocumentToNode.XMLROOTSTART" in ::jstatic)) {
            ::jstatic["DocumentToNode.XMLROOTSTART"] <- null;
            ::jstatic["DocumentToNode.XMLROOTSTART"] <- "<?xml";
        }
        return ::jstatic["DocumentToNode.XMLROOTSTART"];
    }
    function staticSet_XMLROOTSTART(value) {
        ::jstatic["DocumentToNode.XMLROOTSTART"] <- value;
        return value;
    };
    function staticGet_XMLROOTEND() {
        if (!("DocumentToNode.XMLROOTEND" in ::jstatic)) {
            ::jstatic["DocumentToNode.XMLROOTEND"] <- null;
            ::jstatic["DocumentToNode.XMLROOTEND"] <- "?>";
        }
        return ::jstatic["DocumentToNode.XMLROOTEND"];
    }
    function staticSet_XMLROOTEND(value) {
        ::jstatic["DocumentToNode.XMLROOTEND"] <- value;
        return value;
    };
    function staticGet_XMLJSPROOTSTART() {
        if (!("DocumentToNode.XMLJSPROOTSTART" in ::jstatic)) {
            ::jstatic["DocumentToNode.XMLJSPROOTSTART"] <- null;
            ::jstatic["DocumentToNode.XMLJSPROOTSTART"] <- "<jsp:root";
        }
        return ::jstatic["DocumentToNode.XMLJSPROOTSTART"];
    }
    function staticSet_XMLJSPROOTSTART(value) {
        ::jstatic["DocumentToNode.XMLJSPROOTSTART"] <- value;
        return value;
    };
    function staticGet_XMLEND() {
        if (!("DocumentToNode.XMLEND" in ::jstatic)) {
            ::jstatic["DocumentToNode.XMLEND"] <- null;
            ::jstatic["DocumentToNode.XMLEND"] <- ">";
        }
        return ::jstatic["DocumentToNode.XMLEND"];
    }
    function staticSet_XMLEND(value) {
        ::jstatic["DocumentToNode.XMLEND"] <- value;
        return value;
    };
    function staticGet_XMLJSPROOTENDSTART() {
        if (!("DocumentToNode.XMLJSPROOTENDSTART" in ::jstatic)) {
            ::jstatic["DocumentToNode.XMLJSPROOTENDSTART"] <- null;
            ::jstatic["DocumentToNode.XMLJSPROOTENDSTART"] <- "</jsp:root";
        }
        return ::jstatic["DocumentToNode.XMLJSPROOTENDSTART"];
    }
    function staticSet_XMLJSPROOTENDSTART(value) {
        ::jstatic["DocumentToNode.XMLJSPROOTENDSTART"] <- value;
        return value;
    };
    

    function jinit_DocumentToNode_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_DocumentToNode();
        return this;
    }
    

    function convertDocumentToNodeString_1(documentString) {
        documentString = ::DocumentToNode.remove_3(documentString, ::DocumentToNode.staticGet_XMLJSPROOTSTART(), ::DocumentToNode.staticGet_XMLEND());
        documentString = ::DocumentToNode.remove_3(documentString, ::DocumentToNode.staticGet_XMLJSPROOTENDSTART(), ::DocumentToNode.staticGet_XMLEND());
        local replaceXmlRoot = ::Replace().jinit_Replace_2(::DocumentToNode.staticGet_XMLROOT(), ::StringUtil.getInstance_0().EMPTY_STRING);
        return replaceXmlRoot.all_1(documentString);
    }
    

    function removeXmlDefinitionFromDocumentString_1(documentString) {
        return ::DocumentToNode.remove_3(documentString, ::DocumentToNode.staticGet_XMLROOTSTART(), ::DocumentToNode.staticGet_XMLROOTEND());
    }
    

    function remove_3(documentString, start, end) {
        local startIndex = 0;
        while (true) {
            let jloopTestN67102 = (((function() { local jassign = ::jcall(documentString, "indexOf_1", start); startIndex = jassign; return jassign; }).call(this)) != ::jint(-1));
            if (!jloopTestN67102) break;
            if ((startIndex >= 0)) {
                local endIndex = ::jcall(documentString, "indexOf_2", end, startIndex);
                if ((endIndex >= 0)) {
                    local startString = ::jcall(documentString, "substring_2", 0, startIndex);
                    local resultString = ::jcall(documentString, "substring_1", ::jint(endIndex + 1));
                    return (startString + resultString);
                }
            }
        }
        return documentString;
    }
}


