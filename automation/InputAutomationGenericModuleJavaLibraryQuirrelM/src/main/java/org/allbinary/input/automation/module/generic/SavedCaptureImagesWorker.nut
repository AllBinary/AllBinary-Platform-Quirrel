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
// package org.allbinary.input.automation.module.generic

::SavedCaptureImagesWorker <- class(::BasicEventHandler) {
    static jclassname = "SavedCaptureImagesWorker";
    static jpackage = "org.allbinary.input.automation.module.generic";
    static jinterfaces = " CaptureWorkerInterface ";
    logUtil = null;
    commonStrings = null;
    running = false;
    screenScavangerRobot = null;
    savedCaptureGenericProfileDataWorkerType = null;

    function initFields_SavedCaptureImagesWorker() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.running = false;
        ;
        ;
    }
    function staticGet_index() {
        if (!("SavedCaptureImagesWorker.index" in ::jstatic)) {
            ::jstatic["SavedCaptureImagesWorker.index"] <- 0;
            ::jstatic["SavedCaptureImagesWorker.index"] <- 0;
        }
        return ::jstatic["SavedCaptureImagesWorker.index"];
    }
    function staticSet_index(value) {
        ::jstatic["SavedCaptureImagesWorker.index"] <- value;
        return value;
    };
    

    function jinit_SavedCaptureImagesWorker_1(savedCaptureGenericProfileDataWorkerType) {
        ::BasicEventHandler.jinit_BasicEventHandler_0.call(this);
        this.initFields_SavedCaptureImagesWorker();
        this.savedCaptureGenericProfileDataWorkerType = savedCaptureGenericProfileDataWorkerType;
        this.screenScavangerRobot = ::ScreenScavangerRobot().jinit_ScreenScavangerRobot_0();
        ::SavedCaptureImagesWorker.staticSet_index(::ProcessingFrameIndexFactory.next_0());
        return this;
    }
    

    function setThread_1(thread) {
    }
    

    function isRunning_0() {
        return this.running;
    }
    

    function setRunning_1(running) {
        this.running = running;
    }
    

    function run_0() {
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, this.commonStrings.RUN);
            this.setRunning_1(true);
            local timeHelper = ::TimeDelayHelper().jinit_TimeDelayHelper_1(1000);
            while (this.isRunning_0()) {
                timeHelper.setStartTimeTNT_0();
                local frame = ::SavedCaptureImagesWorker.staticGet_index();
                local filePathStringBuffer = ::StringMaker().jinit_StringMaker_0();
                filePathStringBuffer.append_1(this.savedCaptureGenericProfileDataWorkerType.getPath_0());
                filePathStringBuffer.append_1(::LongUtil.fillIn_1(::jcall(frame, "toString_0")));
                filePathStringBuffer.append_1(::MediaDataFactory.getInstance_0().JPG.getExtension_0());
                local filePath = ::jcall(filePathStringBuffer, "toString_0");
                this.logUtil.putF_3(("Loading Image File Path: " + filePath), this, this.commonStrings.RUN);
                local file = ::File().jinit_File_1(filePath);
                if (file.isFile_0()) {
                    local bufferedImage = ::ImageIO.read_1(file);
                    ::SavedCaptureImagesWorker.staticSet_index((::SavedCaptureImagesWorker.staticGet_index() + 1));
                    ::CapturedBufferedImagesCacheSingleton.getInstance_0().add_1(::BufferedImageFrameCacheable().jinit_BufferedImageFrameCacheable_2(bufferedImage, frame));
                    local capturedImageEvent = ::CapturedImageWorkerResultsEvent().jinit_CapturedImageWorkerResultsEvent_3(this, frame, bufferedImage);
                    this.fireEvent_1(capturedImageEvent);
                } else {
                    this.logUtil.putF_3(("Could Not Load File: " + filePath), this, this.commonStrings.RUN);
                }
                this.logUtil.putF_3((::CommonLabels.getInstance_0().ELAPSED + ::jstr(timeHelper.getElapsedTNT_0())), this, this.commonStrings.RUN);
                this.setRunning_1(false);
            }
            this.logUtil.putF_3(this.commonStrings.END, this, this.commonStrings.RUN);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.RUN, e);
            } else {
                throw jcaught0;
            }
        }
    }
}


