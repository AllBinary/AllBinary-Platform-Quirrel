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

::CategoryUtil <- class(::JObject) {
    static jclassname = "CategoryUtil";
    static jpackage = "org.allbinary.business.category";
    static jinterfaces = " ";

    function initFields_CategoryUtil() {
    }
    

    function jinit_CategoryUtil_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_CategoryUtil();
        return this;
    }
    

    function getPathLevel_1(categoryPath) {
        local count = ::StringUtils.countMatches_2(::jcall(categoryPath, "toString_0"), ::AbPathData.getInstance_0().SEPARATOR);
        return count;
    }
    

    function getNameFromNode_1(node) {
        local attributes = node.getAttributes_0();
        local attrNode = attributes.getNamedItem_1(::CategoryData.getInstance_0().LABEL);
        if ((attrNode != null)) {
            return attrNode.getValue_0();
        } else {
            local labelNode = ::DomSearchHelper.getNodeNoThrow_2(::CategoryData.getInstance_0().LABEL, node.getChildNodes_0());
            if ((labelNode != null)) {
                return ::DomNodeHelper.getTextNodeValue_1(labelNode);
            }
        }
        return ::StringUtil.getInstance_0().EMPTY_STRING;
    }
}


