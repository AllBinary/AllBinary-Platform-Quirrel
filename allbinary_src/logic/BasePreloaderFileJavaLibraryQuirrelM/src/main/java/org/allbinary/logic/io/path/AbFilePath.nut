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
// package org.allbinary.logic.io.path

::AbFilePath <- class(::AbPath) {
    static jclassname = "AbFilePath";
    static jpackage = "org.allbinary.logic.io.path";
    static jinterfaces = " ";

    function initFields_AbFilePath() {
    }
    

    function jinit_AbFilePath_1(aPath) {
        ::AbPath.jinit_AbPath_2.call(this, ::StringUtil.getInstance_0().EMPTY_STRING, ::StringUtil.getInstance_0().EMPTY_STRING);
        this.initFields_AbFilePath();
        local pathData = ::AbPathData.getInstance_0();
        local abPathUtil = ::PathUtil.getInstance_0();
        this.schema = this.getSchema_1(aPath);
        this.setName_1(pathData.getNameFromPath_1(aPath));
        this.setPath_1(abPathUtil.adjust_1(this.getPathFromPath_1(::jcall(abPathUtil.removeNameFromPath_1(aPath), "toString_0"))));
        return this;
    }
}


