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
// package org.allbinary.logic.communication.http

::AcceptableResponse <- class(::JObject) {
    static jclassname = "AcceptableResponse";
    static jpackage = "org.allbinary.logic.communication.http";
    static jinterfaces = " ";
    logUtil = null;
    commonStrings = null;

    function initFields_AcceptableResponse() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
    }
    

    function jinit_AcceptableResponse_3(candidate, tagName, index) {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_AcceptableResponse();
        this.logUtil.putF_3(tagName, this, this.commonStrings.CONSTRUCTOR);
        local acceptableResponseUtil = ::AcceptableResponseUtil.getInstance_0();
        acceptableResponseUtil.candidateVector.addAt_2(index, candidate);
        acceptableResponseUtil.tagNameVector.addAt_2(index, tagName);
        return this;
    }
}


