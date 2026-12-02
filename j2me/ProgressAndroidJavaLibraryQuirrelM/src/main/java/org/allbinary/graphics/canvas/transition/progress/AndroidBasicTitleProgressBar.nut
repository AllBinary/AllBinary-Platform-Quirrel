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

::AndroidBasicTitleProgressBar <- class(::ProgressCanvas) {
    static jclassname = "AndroidBasicTitleProgressBar";
    static jpackage = "org.allbinary.graphics.canvas.transition.progress";
    static jinterfaces = " DisplayChangeEventListener ";
    showTitleProgressBarRunnable = null;
    dismissTitleProgressBarRunnable = null;
    titleProgressDialogPortionSetProgressRunnable = null;
    titleProgressDialogSetProgressRunnable = null;
    midletActivity = null;
    portion = 0;
    IMAGE = null;
    image = null;
    animation = null;

    function initFields_AndroidBasicTitleProgressBar() {
        this.showTitleProgressBarRunnable = ::NullRunnable.getInstance_0();
        this.dismissTitleProgressBarRunnable = ::NullRunnable.getInstance_0();
        this.titleProgressDialogPortionSetProgressRunnable = ::NullRunnable.getInstance_0();
        this.titleProgressDialogSetProgressRunnable = ::NullRunnable.getInstance_0();
        this.midletActivity = ::AndroidUtil.staticGet_NULL_ACTIVITY();
        this.portion = 0;
        this.IMAGE = ::jnewarray(4, null);
        this.image = ::NullImage.staticGet_NULL_IMAGE();
        this.animation = ::NullAnimationFactory.getFactoryInstance_0().getInstance_1(0);
    }
    function staticGet_RESOURCE() {
        if (!("AndroidBasicTitleProgressBar.RESOURCE" in ::jstatic)) {
            ::jstatic["AndroidBasicTitleProgressBar.RESOURCE"] <- null;
            ::jstatic["AndroidBasicTitleProgressBar.RESOURCE"] <- "ProgressImage";
        }
        return ::jstatic["AndroidBasicTitleProgressBar.RESOURCE"];
    }
    function staticSet_RESOURCE(value) {
        ::jstatic["AndroidBasicTitleProgressBar.RESOURCE"] <- value;
        return value;
    };
    function staticGet_background() {
        if (!("AndroidBasicTitleProgressBar.background" in ::jstatic)) {
            ::jstatic["AndroidBasicTitleProgressBar.background"] <- 0;
            ::jstatic["AndroidBasicTitleProgressBar.background"] <- 0;
        }
        return ::jstatic["AndroidBasicTitleProgressBar.background"];
    }
    function staticSet_background(value) {
        ::jstatic["AndroidBasicTitleProgressBar.background"] <- value;
        return value;
    };
    

    function jinit_AndroidBasicTitleProgressBar_3(title, backgroundBasicColor, foregroundBasicColor) {
        ::ProgressCanvas.jinit_ProgressCanvas_3.call(this, title, backgroundBasicColor, foregroundBasicColor);
        this.initFields_AndroidBasicTitleProgressBar();
        this.init_0();
        ::DisplayChangeEventHandler.getInstance_0().addListenerInterface_1(this);
        local size = this.IMAGE.len();
        for (local index = 0; (index < size); index++) {
            this.IMAGE[index] = ::NullImage.staticGet_NULL_IMAGE();
        }
        return this;
    }
    

    function init_0() {
        try {
            if ((::AndroidBasicTitleProgressBar.staticGet_background() != 0)) {
                ::ResourceUtil.getInstance_0().addResource_2(::AndroidBasicTitleProgressBar.staticGet_RESOURCE(), ::AndroidBasicTitleProgressBar.staticGet_background());
                ::GameFeatureImageCacheFactory.init_0();
                this.image = ::ImageCacheFactory.getInstance_0().getWithKey_1(::AndroidBasicTitleProgressBar.staticGet_RESOURCE());
            }
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function initActivity_1(activity) {
        try {
            if ((this.midletActivity != activity)) {
                this.midletActivity = activity;
                this.showTitleProgressBarRunnable = ::ShowTitleProgressBarRunnable().jinit_ShowTitleProgressBarRunnable_2(this.midletActivity, this);
                this.dismissTitleProgressBarRunnable = ::DismissTitleProgressBarRunnable().jinit_DismissTitleProgressBarRunnable_2(this.midletActivity, this);
                this.titleProgressDialogSetProgressRunnable = ::TitleProgressBarSetProgressRunnable().jinit_TitleProgressBarSetProgressRunnable_2(this.midletActivity, this);
                this.titleProgressDialogPortionSetProgressRunnable = ::TitleProgressBarPortionSetProgressRunnable().jinit_TitleProgressBarPortionSetProgressRunnable_2(this.midletActivity, this);
                this.loadProgressImages_0();
            }
            this.updateCurrent_0();
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.INIT, e);
            } else {
                throw jcaught1;
            }
        }
    }
    

    function updateCurrent_0() {
        try {
            if (!this.isBackground_0()) {
                this.animation = ::NullAnimationFactory.getFactoryInstance_0().getInstance_1(0);
            } else if ((::AndroidBasicTitleProgressBar.staticGet_background() != 0)) {
                local displayInfo = ::DisplayInfoSingleton.getInstance_0();
                local currentImage = null;
                if (displayInfo.isPortrait_0()) {
                    currentImage = this.getImage_1(0);
                } else {
                    currentImage = this.getImage_1(2);
                }
                if ((currentImage == null)) {
                    this.animation = ::NullAnimationFactory.getFactoryInstance_0().getInstance_1(0);
                } else {
                    this.animation = ::ImageAnimation().jinit_ImageAnimation_2(currentImage, ::AnimationBehavior.getInstance_0());
                }
            }
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.UPDATE, e);
            } else {
                throw jcaught2;
            }
        }
    }
    

    function onEvent_1(eventObject) {
        ::ForcedLogUtil.log_2(::EventStrings.getInstance_0().PERFORMANCE_MESSAGE, this);
    }
    

    function onDisplayChangeEvent_1(displayChangeEvent) {
        try {
            this.loadProgressImages_0();
            this.updateCurrent_0();
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            this.logUtil.putF_3((this.commonStrings.EXCEPTION_LABEL + ::ExceptionUtil.getInstance_0().getStackTrace_1(e)), this, this.canvasStrings.ON_DISPLAY_CHANGE_EVENT);
            this.animation = ::NullAnimationFactory.getFactoryInstance_0().getInstance_1(0);
            } else {
                throw jcaught3;
            }
        }
    }
    

    function loadProgressImages_0() {
        try {
            local displayInfo = ::DisplayInfoSingleton.getInstance_0();
            local lastWidth = displayInfo.getLastWidth_0();
            local lastHeight = displayInfo.getLastHeight_0();
            if (displayInfo.isPortraitWH_2(lastWidth, lastHeight)) {
                this.setImages_3(0, lastWidth, lastHeight);
            } else {
                this.setImages_3(2, lastWidth, lastHeight);
            }
        } catch (jcaught4v) {
            local jcaught4 = ::jcatch(jcaught4v);
            if (::jinstanceof(jcaught4, "IllegalArgumentException")) {
                local e = jcaught4;
            this.logUtil.putF_3(("IllegalArgumentException " + ::ExceptionUtil.getInstance_0().getStackTrace_1(e)), this, "loadProgressImages");
            this.animation = ::NullAnimationFactory.getFactoryInstance_0().getInstance_1(0);
            } else if (::jinstanceof(jcaught4, "Exception")) {
                local e = jcaught4;
            this.logUtil.putF_3((this.commonStrings.EXCEPTION_LABEL + ::ExceptionUtil.getInstance_0().getStackTrace_1(e)), this, "loadProgressImages");
            this.animation = ::NullAnimationFactory.getFactoryInstance_0().getInstance_1(0);
            } else {
                throw jcaught4;
            }
        }
    }
    

    function isInitialized_0() {
        if ((this.midletActivity != ::AndroidUtil.staticGet_NULL_ACTIVITY())) {
            return true;
        } else {
            return false;
        }
    }
    

    function start_0() {
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.START_METHOD_NAME);
            ::ProgressCanvas.start_0.call(this);
            this.midletActivity.runOnUiThread_1(this.showTitleProgressBarRunnable);
        } catch (jcaught5v) {
            local jcaught5 = ::jcatch(jcaught5v);
            if (::jinstanceof(jcaught5, "Exception")) {
                local e = jcaught5;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.START_METHOD_NAME, e);
            } else {
                throw jcaught5;
            }
        }
    }
    

    function end_0() {
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.END_METHOD_NAME);
            this.midletActivity.runOnUiThread_1(this.dismissTitleProgressBarRunnable);
            ::ProgressCanvas.end_0.call(this);
        } catch (jcaught6v) {
            local jcaught6 = ::jcatch(jcaught6v);
            if (::jinstanceof(jcaught6, "Exception")) {
                local e = jcaught6;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.END_METHOD_NAME, e);
            } else {
                throw jcaught6;
            }
        }
    }
    

    function addEarlyPortion_3(value, text, index) {
        try {
            this.portion = value;
            ::ProgressCanvas.addEarlyPortion_3.call(this, value, text, index);
            if ((this.midletActivity != ::AndroidUtil.staticGet_NULL_ACTIVITY())) {
                this.midletActivity.runOnUiThread_1(this.titleProgressDialogPortionSetProgressRunnable);
            }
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
    

    function addPortion_3(value, text, index) {
        try {
            this.portion = value;
            ::ProgressCanvas.addPortion_3.call(this, value, text, index);
            this.midletActivity.runOnUiThread_1(this.titleProgressDialogPortionSetProgressRunnable);
        } catch (jcaught8v) {
            local jcaught8 = ::jcatch(jcaught8v);
            if (::jinstanceof(jcaught8, "Exception")) {
                local e = jcaught8;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.ADD_PORTION, e);
            } else {
                throw jcaught8;
            }
        }
    }
    

    function addNormalPortion_2(value, text) {
        try {
            this.portion = value;
            ::ProgressCanvas.addNormalPortion_2.call(this, value, text);
            this.midletActivity.runOnUiThread_1(this.titleProgressDialogPortionSetProgressRunnable);
        } catch (jcaught9v) {
            local jcaught9 = ::jcatch(jcaught9v);
            if (::jinstanceof(jcaught9, "Exception")) {
                local e = jcaught9;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.ADD_PORTION, e);
            } else {
                throw jcaught9;
            }
        }
    }
    

    function setValue_1(value) {
        try {
            ::ProgressCanvas.setValue_1.call(this, value);
            this.midletActivity.runOnUiThread_1(this.titleProgressDialogSetProgressRunnable);
        } catch (jcaught10v) {
            local jcaught10 = ::jcatch(jcaught10v);
            if (::jinstanceof(jcaught10, "Exception")) {
                local e = jcaught10;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "setValue", e);
            } else {
                throw jcaught10;
            }
        }
    }
    

    function waitUntilDisplayed_0() {
    }
    

    function setImages_3(index, lastWidth, lastHeight) {
        local image = this.image;
        if ((image != ::NullImage.staticGet_NULL_IMAGE())) {
            if (::Features.getInstance_0().isFeature_1(::MainFeatureFactory.getInstance_0().FULL_SCREEN)) {
                if ((this.IMAGE[index] == ::NullImage.staticGet_NULL_IMAGE())) {
                    this.IMAGE[index] = ::ImageScaleUtil.getInstance_0().createImage2_7(::ImageCacheFactory.getInstance_0(), image, ::jtofloat(lastWidth), ::jtofloat(image.getWidth_0()), ::jtofloat(::jtofloat(lastHeight) - 20.0), ::jtofloat(image.getHeight_0()), false);
                }
            } else {
                local nextIndex = ::jint(index + 1);
                if ((this.IMAGE[nextIndex] == ::NullImage.staticGet_NULL_IMAGE())) {
                    this.IMAGE[nextIndex] = ::ImageScaleUtil.getInstance_0().createImage2_7(::ImageCacheFactory.getInstance_0(), image, ::jtofloat(lastWidth), ::jtofloat(image.getWidth_0()), ::jtofloat(::jtofloat(lastHeight) - 28.0), ::jtofloat(image.getHeight_0()), false);
                }
            }
        }
    }
    

    function initOpenGL_1(graphics) {
        this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.INIT);
        this.image = ::GameFeatureImageCacheFactory.getInstance_0().getWithKey_1(::AndroidBasicTitleProgressBar.staticGet_RESOURCE());
        local preResourceImageUtil = ::PreResourceImageUtil.getInstance_0();
        local size = this.IMAGE.len();
        for (local index = 0; (index < size); index++) {
            if ((this.IMAGE[index] != ::NullImage.staticGet_NULL_IMAGE())) {
                this.IMAGE[index] = preResourceImageUtil.encapsulate_1(this.IMAGE[index]);
            }
        }
        this.updateCurrent_0();
    }
    

    function update_1(graphics) {
        this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.UPDATE);
        this.initOpenGL_1(graphics);
        this.image = ::GameFeatureImageCacheFactory.getInstance_0().getWithKey_1(::AndroidBasicTitleProgressBar.staticGet_RESOURCE());
        local preResourceImageUtil = ::PreResourceImageUtil.getInstance_0();
        local size = this.IMAGE.len();
        for (local index = 0; (index < size); index++) {
            if ((this.IMAGE[index] != ::NullImage.staticGet_NULL_IMAGE())) {
                preResourceImageUtil.update_2(graphics, this.IMAGE[index]);
            }
        }
    }
    

    function getImage_1(index) {
        local image = ::NullImage.staticGet_NULL_IMAGE();
        if (::Features.getInstance_0().isFeature_1(::MainFeatureFactory.getInstance_0().FULL_SCREEN)) {
            image = this.IMAGE[index];
        } else {
            image = this.IMAGE[::jint(index + 1)];
        }
        return image;
    }
    

    function paint2_1(graphics) {
        try {
            this.animation.paintXY_3(graphics, 0, 20);
            ::ProgressCanvas.paint2_1.call(this, graphics);
        } catch (jcaught11v) {
            local jcaught11 = ::jcatch(jcaught11v);
            if (::jinstanceof(jcaught11, "Exception")) {
                local e = jcaught11;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.canvasStrings.PAINT, e);
            } else {
                throw jcaught11;
            }
        }
    }
    

    function setBackgroundResource_1(background) {
        ::AndroidBasicTitleProgressBar.staticSet_background(background);
    }
    

    function setBackground_1(background) {
        ::ProgressCanvas.setBackground_1.call(this, background);
        this.updateCurrent_0();
    }
    

    function setPortion_1(portion) {
        this.portion = portion;
    }
    

    function getPortion_0() {
        return this.portion;
    }
}


