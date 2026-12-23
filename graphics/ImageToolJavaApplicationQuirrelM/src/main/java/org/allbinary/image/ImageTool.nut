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
// package org.allbinary.image

::ImageTool <- class(::JObject) {
    static jclassname = "ImageTool";
    static jpackage = "org.allbinary.image";
    static jinterfaces = " ";
    logUtil = null;

    function initFields_ImageTool() {
        this.logUtil = ::LogUtil.getInstance_0();
    }
    

    function jinit_ImageTool_0() {
        ::JObject.jinit_JObject_0.call(this);
        this.initFields_ImageTool();
        return this;
    }
    

    function main_1(args) {
        ::EventQueue.invokeLater_1(::ImageTool_ImageTool_Anon_main_1().jinit_ImageTool_ImageTool_Anon_main_1_0());
    }
}

::ImageTool_ImageTool_Anon_main_1 <- class(::ARunnable) {
    static jclassname = "ImageTool_ImageTool_Anon_main_1";
    static jpackage = "org.allbinary.image";
    static jinterfaces = " ";

    function initFields_ImageTool_ImageTool_Anon_main_1() {
    }
        

        function jinit_ImageTool_ImageTool_Anon_main_1_0() {
            ::ARunnable.jinit_ARunnable_0.call(this);
            this.initFields_ImageTool_ImageTool_Anon_main_1();
            return this;
        }
        

        function run_0() {
            local logUtil = ::LogUtil.getInstance_0();
            local commonStrings = ::CommonStrings.getInstance_0();
            try {
                logUtil.putF_3(commonStrings.START, this, commonStrings.RUN);
                ::ImageToolJFrame().jinit_ImageToolJFrame_0().setVisible_1(true);
            } catch (jcaught0v) {
                local jcaught0 = ::jcatch(jcaught0v);
                if (::jinstanceof(jcaught0, "Exception")) {
                    local e = jcaught0;
                logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
                } else {
                    throw jcaught0;
                }
            }
        }
}


