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
// package org.allbinary.graphics.canvas.transition.progress

::AndroidTitleProgressBar <- class(::ProgressCanvas) {
    static jclassname = "AndroidTitleProgressBar";
    static jpackage = "org.allbinary.graphics.canvas.transition.progress";
    static jinterfaces = " ";
    showTitleProgressBarRunnable = null;
    dismissTitleProgressBarRunnable = null;
    progressDialogPortionSetProgressRunnable = null;
    progressDialogSetProgressRunnable = null;
    progressActivity = null;
    portion = 0;

    function initFields_AndroidTitleProgressBar() {
        this.showTitleProgressBarRunnable = ::AndroidTitleProgressBar_ShowTitleProgressBarRunnable().jinit_AndroidTitleProgressBar_ShowTitleProgressBarRunnable_2(this, this);
        this.dismissTitleProgressBarRunnable = ::AndroidTitleProgressBar_DismissTitleProgressBarRunnable().jinit_AndroidTitleProgressBar_DismissTitleProgressBarRunnable_2(this, this);
        this.progressDialogPortionSetProgressRunnable = ::AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable().jinit_AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable_2(this, this);
        this.progressDialogSetProgressRunnable = ::AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable().jinit_AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable_2(this, this);
        this.progressActivity = ::NullProgressActivity.staticGet_NULL_PROGRESS_ACTIVITY();
        this.portion = 0;
    }
    

    function jinit_AndroidTitleProgressBar_3(title, backgroundBasicColor, foregroundBasicColor) {
        ::ProgressCanvas.jinit_ProgressCanvas_3.call(this, title, backgroundBasicColor, foregroundBasicColor);
        this.initFields_AndroidTitleProgressBar();
        return this;
    }
    

    function init_1(activity) {
        if (activity != null && !::jinstanceof(activity, "ProgressActivityInterface")) return ::ProgressCanvas.init_1.call(this, activity);
        this.progressActivity = activity;
    }
    

    function isInitialized_0() {
        if ((this.progressActivity != ::NullProgressActivity.staticGet_NULL_PROGRESS_ACTIVITY())) {
            return true;
        } else {
            return false;
        }
    }
    

    function start_0() {
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.START_METHOD_NAME);
            ::ProgressCanvas.start_0.call(this);
            this.progressActivity.runOnUiThread_1(this.showTitleProgressBarRunnable);
        } catch (jcaught4v) {
            local jcaught4 = ::jcatch(jcaught4v);
            if (::jinstanceof(jcaught4, "Exception")) {
                local e = jcaught4;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.START_METHOD_NAME, e);
            } else {
                throw jcaught4;
            }
        }
    }
    

    function end_0() {
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.END_METHOD_NAME);
            this.progressActivity.runOnUiThread_1(this.dismissTitleProgressBarRunnable);
            ::ProgressCanvas.end_0.call(this);
        } catch (jcaught5v) {
            local jcaught5 = ::jcatch(jcaught5v);
            if (::jinstanceof(jcaught5, "Exception")) {
                local e = jcaught5;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.END_METHOD_NAME, e);
            } else {
                throw jcaught5;
            }
        }
    }
    

    function addPortion_3(value, text, index) {
        try {
            ::ProgressCanvas.addPortion_3.call(this, value, text, index);
            this.portion = value;
            this.progressActivity.runOnUiThread_1(this.progressDialogPortionSetProgressRunnable);
        } catch (jcaught6v) {
            local jcaught6 = ::jcatch(jcaught6v);
            if (::jinstanceof(jcaught6, "Exception")) {
                local e = jcaught6;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.ADD_PORTION, e);
            } else {
                throw jcaught6;
            }
        }
    }
    

    function addNormalPortion_2(value, text) {
        try {
            ::ProgressCanvas.addNormalPortion_2.call(this, value, text);
            this.portion = value;
            this.progressActivity.runOnUiThread_1(this.progressDialogPortionSetProgressRunnable);
        } catch (jcaught7v) {
            local jcaught7 = ::jcatch(jcaught7v);
            if (::jinstanceof(jcaught7, "Exception")) {
                local e = jcaught7;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.ADD_PORTION, e);
            } else {
                throw jcaught7;
            }
        }
    }
    

    function setValue_1(value) {
        try {
            ::ProgressCanvas.setValue_1.call(this, value);
            this.progressActivity.runOnUiThread_1(this.progressDialogSetProgressRunnable);
        } catch (jcaught8v) {
            local jcaught8 = ::jcatch(jcaught8v);
            if (::jinstanceof(jcaught8, "Exception")) {
                local e = jcaught8;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "setValue", e);
            } else {
                throw jcaught8;
            }
        }
    }
    

    function waitUntilDisplayed_0() {
    }
    

    function paint_1(graphics) {
    }
}

::AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable <- class(::JObject) {
    static jclassname = "AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable";
    static jpackage = "org.allbinary.graphics.canvas.transition.progress";
    static jinterfaces = " Runnable ";
    jouter = null;
    androidTitleProgressBar = null;

    function initFields_AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable() {
            ;
            ;
    }
        

        function jinit_AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable_2(jouter, androidTitleProgressBar) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_AndroidTitleProgressBar_TitleProgressBarSetProgressRunnable();
            this.jouter = jouter;
            this.androidTitleProgressBar = androidTitleProgressBar;
            return this;
        }
        

        function run_0() {
            local logUtil = ::LogUtil.getInstance_0();
            local commonStrings = ::CommonStrings.getInstance_0();
            try {
                local value = ::jd2i(this.androidTitleProgressBar.getValue_0());
                this.androidTitleProgressBar.progressActivity.onTitleProgressBarSetProgress_1(value);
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

::AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable <- class(::JObject) {
    static jclassname = "AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable";
    static jpackage = "org.allbinary.graphics.canvas.transition.progress";
    static jinterfaces = " Runnable ";
    jouter = null;
    androidTitleProgressBar = null;

    function initFields_AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable() {
            ;
            ;
    }
        

        function jinit_AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable_2(jouter, androidTitleProgressBar) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_AndroidTitleProgressBar_TitleProgressBarPortionSetProgressRunnable();
            this.jouter = jouter;
            this.androidTitleProgressBar = androidTitleProgressBar;
            return this;
        }
        

        function run_0() {
            local logUtil = ::LogUtil.getInstance_0();
            local commonStrings = ::CommonStrings.getInstance_0();
            try {
                local value = ::jint(((this.androidTitleProgressBar.getValue_0() + (this.androidTitleProgressBar.portion != 0 ? this.androidTitleProgressBar.getMaxValue_0() / this.androidTitleProgressBar.portion : ::jfdiv(this.androidTitleProgressBar.getMaxValue_0(), this.androidTitleProgressBar.portion)))));
                this.androidTitleProgressBar.progressActivity.onTitleProgressBarSetProgress_1(value);
            } catch (jcaught1v) {
                local jcaught1 = ::jcatch(jcaught1v);
                if (::jinstanceof(jcaught1, "Exception")) {
                    local e = jcaught1;
                logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
                } else {
                    throw jcaught1;
                }
            }
        }
}

::AndroidTitleProgressBar_ShowTitleProgressBarRunnable <- class(::JObject) {
    static jclassname = "AndroidTitleProgressBar_ShowTitleProgressBarRunnable";
    static jpackage = "org.allbinary.graphics.canvas.transition.progress";
    static jinterfaces = " Runnable ";
    jouter = null;
    androidTitleProgressBar = null;

    function initFields_AndroidTitleProgressBar_ShowTitleProgressBarRunnable() {
            ;
            ;
    }
        

        function jinit_AndroidTitleProgressBar_ShowTitleProgressBarRunnable_2(jouter, androidTitleProgressBar) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_AndroidTitleProgressBar_ShowTitleProgressBarRunnable();
            this.jouter = jouter;
            this.androidTitleProgressBar = androidTitleProgressBar;
            return this;
        }
        

        function run_0() {
            local logUtil = ::LogUtil.getInstance_0();
            local commonStrings = ::CommonStrings.getInstance_0();
            try {
                local maxValue = ::jd2i(this.androidTitleProgressBar.getMaxValue_0());
                this.androidTitleProgressBar.progressActivity.onShowTitleProgressBar_2(maxValue, false);
            } catch (jcaught2v) {
                local jcaught2 = ::jcatch(jcaught2v);
                if (::jinstanceof(jcaught2, "Exception")) {
                    local e = jcaught2;
                logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
                } else {
                    throw jcaught2;
                }
            }
        }
}

::AndroidTitleProgressBar_DismissTitleProgressBarRunnable <- class(::JObject) {
    static jclassname = "AndroidTitleProgressBar_DismissTitleProgressBarRunnable";
    static jpackage = "org.allbinary.graphics.canvas.transition.progress";
    static jinterfaces = " Runnable ";
    jouter = null;
    androidTitleProgressBar = null;

    function initFields_AndroidTitleProgressBar_DismissTitleProgressBarRunnable() {
            ;
            ;
    }
        

        function jinit_AndroidTitleProgressBar_DismissTitleProgressBarRunnable_2(jouter, androidTitleProgressBar) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_AndroidTitleProgressBar_DismissTitleProgressBarRunnable();
            this.jouter = jouter;
            this.androidTitleProgressBar = androidTitleProgressBar;
            return this;
        }
        

        function run_0() {
            local logUtil = ::LogUtil.getInstance_0();
            local commonStrings = ::CommonStrings.getInstance_0();
            try {
                this.androidTitleProgressBar.progressActivity.onDismissTitleProgressBar_0();
            } catch (jcaught3v) {
                local jcaught3 = ::jcatch(jcaught3v);
                if (::jinstanceof(jcaught3, "Exception")) {
                    local e = jcaught3;
                logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
                } else {
                    throw jcaught3;
                }
            }
        }
}


