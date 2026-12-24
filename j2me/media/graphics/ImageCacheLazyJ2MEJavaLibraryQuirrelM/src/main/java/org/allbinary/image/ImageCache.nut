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

::ImageCache <- class(::ImageCacheBase) {
    static jclassname = "ImageCache";
    static jpackage = "org.allbinary.image";
    static jinterfaces = " ";
    static jclinitstate = [0, "ImageCache"];
    tsUtil = null;
    concurrentImageLoadingProcessor = null;
    commonStrings = null;
    commonSeps = null;
    resourceUtil = null;
    gameGlobalsFactory = null;
    gdResources = null;
    loadNowList = null;
    loadSoonList = null;
    loadList = null;
    loadAfterList = null;
    lock = null;
    firstTime = false;
    totalLoaded = 0;
    progressEnded = false;
    hasAnyLazyAnimationFactories = false;
    processor = null;
    endProcessor = null;
    LOAD_IMAGE_FOR_ANIMATION = null;

    function initFields_ImageCache() {
        this.tsUtil = ::TsUtil.getInstance_0();
        this.concurrentImageLoadingProcessor = ::ConcurrentImageLoadingProcessor().jinit_ConcurrentImageLoadingProcessor_1(this);
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.commonSeps = ::CommonSeps.getInstance_0();
        this.resourceUtil = ::ResourceUtil.getInstance_0();
        this.gameGlobalsFactory = ::GameGlobalsFactory.getInstance_0();
        this.gdResources = ::GDResources.getInstance_0();
        this.loadNowList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.loadSoonList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.loadList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.loadAfterList = ::BasicArrayListD().jinit_BasicArrayListD_0();
        this.lock = ::SynchObject().jinit_SynchObject_0();
        this.firstTime = true;
        this.totalLoaded = 0;
        this.progressEnded = false;
        this.hasAnyLazyAnimationFactories = false;
        this.processor = ::ImageCache_FirstProcessor().jinit_ImageCache_FirstProcessor_1(this);
        this.endProcessor = ::Processor.getInstance_0();
        this.LOAD_IMAGE_FOR_ANIMATION = "Load Image Animation";
    }
    function staticGet_NULL_IMAGE_CACHE() {
        if (::ImageCache.jclinitstate[0] != 3) {
            ::jclinit(::ImageCache);
            if (!("ImageCache.NULL_IMAGE_CACHE" in ::jstatic)) {
                ::jstatic["ImageCache.NULL_IMAGE_CACHE"] <- null;
                ::jstatic["ImageCache.NULL_IMAGE_CACHE"] <- ::ImageCache().jinit_ImageCache_0();
            }
        }
        return ::jstatic["ImageCache.NULL_IMAGE_CACHE"];
    }
    function staticSet_NULL_IMAGE_CACHE(value) {
        if (::ImageCache.jclinitstate[0] != 3) ::jclinit(::ImageCache);
        ::jstatic["ImageCache.NULL_IMAGE_CACHE"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::ImageCache, ["NULL_IMAGE_CACHE"]);
    }
    

    function jinit_ImageCache_0() {
        if (::ImageCache.jclinitstate[0] != 3) ::jclinit(::ImageCache);
        ::ImageCacheBase.jinit_ImageCacheBase_0.call(this);
        this.initFields_ImageCache();
        return this;
    }
    

    function firstProcess_0() {
        local logUtil = ::LogUtil.getInstance_0();
        local isHTML = ::J2MEUtil.isHTML_0();
        if (isHTML) {
            this.processor = ::Processor.getInstance_0();
            this.endProcessor = ::ImageCache_HTMLEndProcessor().jinit_ImageCache_HTMLEndProcessor_1(this);
        } else {
            this.processor = ::ImageCache_NotHTMLProcessor().jinit_ImageCache_NotHTMLProcessor_1(this);
            this.endProcessor = ::ImageCache_NotHTMLEndProcessor().jinit_ImageCache_NotHTMLEndProcessor_1(this);
            try {
                this.runTask_0();
            } catch (jcaught0v) {
                local jcaught0 = ::jcatch(jcaught0v);
                if (::jinstanceof(jcaught0, "Exception")) {
                    local e = jcaught0;
                logUtil.putF_3(this.commonStrings.EXCEPTION, this, this.commonStrings.END_METHOD_NAME);
                } else {
                    throw jcaught0;
                }
            }
        }
    }
    

    function addListener_1(renderer) {
    }
    

    function waitForLoadNow_0() {
        if (this.firstTime) {
            local abToGBUtil = ::ABToGBUtil.getInstance_0();
            local abCanvas = abToGBUtil.abCanvas;
            while (((::jcall(this.loadNowList, "isEmpty_0") && ((!abCanvas.isInitialized_0() || ((abCanvas.isInitialized_0() && this.hasAnyLazyAnimationFactories))))) && !this.progressEnded)) {
                ::Thread.sleep_1(120);
            }
            this.firstTime = false;
        }
    }
    

    function loadImageForAnimation_0() {
        local lazyImageRotationAnimation = null;
        {
            if (::jcall(this.loadNowList, "isEmpty_0")) {
                this.endProcessor.process_0();
                if (::jcall(this.loadSoonList, "isEmpty_0")) {
                    if (::jcall(this.loadAfterList, "isEmpty_0")) {
                        if (this.firstTime) {
                        } else if (this.gameGlobalsFactory.newCanvas) {
                        } else {
                            this.loadNextImage_0();
                        }
                        return;
                    } else {
                        lazyImageRotationAnimation = this.loadAfterList.get_1(0);
                        if (this.loadImageForLazyAnimation_1(lazyImageRotationAnimation)) {
                            this.loadAfterList.remove_1(lazyImageRotationAnimation);
                        }
                    }
                } else {
                    lazyImageRotationAnimation = this.loadSoonList.get_1(0);
                    if (this.loadImageForLazyAnimation_1(lazyImageRotationAnimation)) {
                        this.loadSoonList.remove_1(lazyImageRotationAnimation);
                    }
                }
                return;
            }
            lazyImageRotationAnimation = this.loadNowList.get_1(0);
        }
        if (this.loadImageForLazyAnimation_1(lazyImageRotationAnimation)) {
            {
                this.loadNowList.remove_1(lazyImageRotationAnimation);
            }
            if ((lazyImageRotationAnimation.layoutIndex != 0)) {
                local list = this.getAssociated_1(lazyImageRotationAnimation);
                {
                    local size = list.size_0();
                    if ((size > 0)) {
                        this.loadSoonList.addAllList_1(list);
                    }
                }
            }
            local progressCanvas = ::ProgressCanvasFactory.getInstance_0();
            local isHTML = ::J2MEUtil.isHTML_0();
            if ((::jcall(this.loadNowList, "isEmpty_0") && ((!isHTML || this.firstTime)))) {
                progressCanvas.endFromInitialLazyLoadingComplete_0();
            } else {
                if (((this.totalLoaded % 10) == 0)) {
                    progressCanvas.addNormalPortion_2(1, this.LOAD_IMAGE_FOR_ANIMATION);
                }
            }
        }
    }
    

    function loadImages_0() {
        while ((!::jcall(this.loadList, "isEmpty_0") || !::jcall(this.loadNowList, "isEmpty_0"))) {
            this.loadImageForAnimations_0();
            this.loadNextImage_0();
        }
    }
    

    function loadImageForAnimations_0() {
        while (!::jcall(this.loadNowList, "isEmpty_0")) {
            this.loadImageForAnimation_0();
        }
    }
    

    function loadRemainingAnimations_0() {
        while ((!::jcall(this.loadAfterList, "isEmpty_0") || !::jcall(this.loadNowList, "isEmpty_0"))) {
            while (!::jcall(this.loadNowList, "isEmpty_0")) {
                this.loadImageForAnimation_0();
            }
            local lazyImageRotationAnimation = null;
            {
                if (!::jcall(this.loadAfterList, "isEmpty_0")) {
                    lazyImageRotationAnimation = this.loadAfterList.removeAt_1(0);
                }
            }
            if ((lazyImageRotationAnimation != null)) {
                this.loadImageForLazyAnimation_1(lazyImageRotationAnimation);
            }
        }
    }
    

    function loadImageForLazyAnimation_1(lazyImageRotationAnimation) {
        local image = lazyImageRotationAnimation.animationInterfaceFactoryInterface.getImage_0();
        if (this.loadImage_1(image)) {
            lazyImageRotationAnimation.setRealAnimation_0();
            return true;
        }
        return false;
    }
    

    function loadNextImage_0() {
        local image = null;
        {
            if ((this.loadList.size_0() == 0)) {
                return;
            }
            image = this.loadList.removeAt_1(0);
        }
        this.loadImage_1(image);
    }
    

    function loadImage_1(image) {
        if (image.isReady_0()) {
            return true;
        } else {
            if ((image.getImage_0() != null)) {
                if (image.setReady_0()) {
                    if (image.isReady_0()) {
                        this.totalLoaded += (this.totalLoaded != 2147483647 ? 1 : -4294967295);
                        return true;
                    }
                }
            } else {
                local key = ::jcall(image, "getName_0");
                local image2 = this.creatImage_1(key);
                if (image2.isReady_0()) {
                    this.init_2(image, image2);
                    return true;
                } else {
                    image.setImage_1(image2.getImage_0());
                }
            }
        }
        return false;
    }
    

    function init_2(image, image2) {
        image.init_1(image2.getImage_0());
    }
    

    function creatImage_1(key) {
        local inputStream = ::jcall(this.resourceUtil, "getResourceAsStream_1", key);
        local image = ::ImageFactory.getInstance_0().createImageFromInputStream_1(inputStream);
        image.setName_1(key);
        return image;
    }
    

    function get_3(caller, width, height) {
        local foundIndex = this.getIndexWH_2(width, height);
        local image = this.getFromAvailable_3(foundIndex, width, height);
        if ((image == ::NullImage.staticGet_NULL_IMAGE())) {
            this.volume = (this.volume + ::jint(width * height));
            if ((this.volume > 32000)) {
                this.tsUtil.gc_0();
                this.volume = 0;
            }
            image = this.createImage_3(caller, width, height);
            if ((this.nextIndex > ::jint(this.widths.len() - 1))) {
                if ((foundIndex == ::jint(-1))) {
                    foundIndex = this.nextIndex;
                    this.widths[this.nextIndex] = width;
                    this.heights[this.nextIndex] = height;
                    this.nextIndex++;
                }
                this.listOfList[foundIndex].add_1(image);
            }
        }
        return image;
    }
    

    function getWithKey_1(key) {
        local image = this.getImage_1(key);
        if ((image == ::NullImage.staticGet_NULL_IMAGE())) {
            local inputStream = null;
            try {
                image = this.createImageFromInputStream_2(key, inputStream);
            } catch (jcaught1v) {
                local jcaught1 = ::jcatch(jcaught1v);
                if (::jinstanceof(jcaught1, "Exception")) {
                    local e = jcaught1;
                this.logUtil.put_4("Exception: Trying Again After GC", this, this.commonStrings.GET, e);
                this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("InputStream: ").append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", inputStream)), "toString_0"), this, this.commonStrings.GET);
                this.tsUtil.gc_0();
                this.tsUtil.gc_0();
                this.logUtil.putF_3(::Memory.getInfo_0(), this, this.commonStrings.GET);
                ::Thread.sleep_1(100);
                image = this.createImageFromInputStream_2(key, inputStream);
                } else {
                    throw jcaught1;
                }
            }
            this.hashtable.put_2(key, image);
        }
        return image;
    }
    

    function getIndex_1(key) {
        local gdResources = ::GDResources.getInstance_0();
        local resourceStringArray = gdResources.resourceStringArray;
        local size = resourceStringArray.len();
        for (local index = 0; (index < size); index++) {
            if ((resourceStringArray[index] == key)) {
                return index;
            }
        }
        this.logUtil.putF_3(::jcall(::StringMaker().jinit_StringMaker_0().append_1("unable to find key: ").append_1(::jcall(::StringUtil.getInstance_0(), "toString_1", key)), "toString_0"), this, this.commonStrings.RUN);
        throw ::RuntimeException().jinit_RuntimeException_0();
    }
    

    function createImageFromInputStream_2(key, inputStream) {
        local gdLazyResources = ::GDLazyResources.getInstance_0();
        local resourceStringArray = gdLazyResources.requiredResourcesBeforeLoadingArray;
        local size = resourceStringArray.len();
        for (local index = 0; (index < size); index++) {
            if ((key == resourceStringArray[index])) {
                return this.creatImage_1(key);
            }
        }
        this.runTask_0();
        local index = this.getIndex_1(key);
        local width = gdLazyResources.imageResourceWidthArray[index];
        local height = gdLazyResources.imageResourceHeightArray[index];
        local image = this.createImageLater_3(key, width, height);
        {
            this.loadList.add_1(image);
        }
        return image;
    }
    

    function createImageLater_3(key, width, height) {
        return ::Image.createImageLater_3(key, width, height);
    }
    

    function getAssociated_1(lazyImageRotationAnimation) {
        local list = ::BasicArrayListD().jinit_BasicArrayListD_0();
        {
            local lazyImageRotationAnimation2 = null;
            local size = this.loadAfterList.size_0();
            for (local index = 0; (index < size); index++) {
                lazyImageRotationAnimation2 = this.loadAfterList.get_1(index);
                if ((lazyImageRotationAnimation2.instanceId == lazyImageRotationAnimation.instanceId)) {
                    list.add_1(lazyImageRotationAnimation2);
                }
            }
            local size2 = list.size_0();
            for (local index = 0; (index < size2); index++) {
                this.loadAfterList.remove_1(list.get_1(index));
            }
        }
        return list;
    }
    

    function add_1(lazyImageRotationAnimation) {
        {
            this.loadAfterList.add_1(lazyImageRotationAnimation);
        }
    }
    

    function insertFirst_1(lazyImageRotationAnimation) {
        if (::jcall(this.loadNowList, "contains_1", lazyImageRotationAnimation)) {
        } else {
            {
                this.loadNowList.add_1(lazyImageRotationAnimation);
                this.loadAfterList.remove_1(lazyImageRotationAnimation);
            }
        }
        this.runTask_0();
    }
    

    function progressEnded_0() {
        this.progressEnded = true;
    }
    

    function runTask_0() {
        this.processor.process_0();
    }
    

    function initProgress_0() {
        if (this.firstTime) {
            this.firstTime = false;
        }
    }
    

    function isLazy_0() {
        return true;
    }
}

::ImageCache_NotHTMLProcessor <- class(::Processor) {
    static jclassname = "ImageCache_NotHTMLProcessor";
    static jpackage = "org.allbinary.image";
    static jinterfaces = " ";
    jouter = null;

    function initFields_ImageCache_NotHTMLProcessor() {
            ;
    }
        

        function process_0() {
            this.jouter.concurrentImageLoadingProcessor.runTask_0();
        }
        

        function jinit_ImageCache_NotHTMLProcessor_1(jouter) {
            ::Processor.jinit_Processor_0.call(this);
            this.initFields_ImageCache_NotHTMLProcessor();
            this.jouter = jouter;
            return this;
        }
}

::ImageCache_NotHTMLEndProcessor <- class(::Processor) {
    static jclassname = "ImageCache_NotHTMLEndProcessor";
    static jpackage = "org.allbinary.image";
    static jinterfaces = " ";
    jouter = null;

    function initFields_ImageCache_NotHTMLEndProcessor() {
            ;
    }
        

        function process_0() {
            local progressCanvas = ::ProgressCanvasFactory.getInstance_0();
            progressCanvas.endIfPaintedSinceStart_0();
        }
        

        function jinit_ImageCache_NotHTMLEndProcessor_1(jouter) {
            ::Processor.jinit_Processor_0.call(this);
            this.initFields_ImageCache_NotHTMLEndProcessor();
            this.jouter = jouter;
            return this;
        }
}

::ImageCache_HTMLEndProcessor <- class(::Processor) {
    static jclassname = "ImageCache_HTMLEndProcessor";
    static jpackage = "org.allbinary.image";
    static jinterfaces = " ";
    jouter = null;

    function initFields_ImageCache_HTMLEndProcessor() {
            ;
    }
        

        function process_0() {
            local size = this.jouter.gdResources.currentLayoutRequiredTotal;
            if ((size == 0)) {
                local progressCanvas = ::ProgressCanvasFactory.getInstance_0();
                progressCanvas.endIfPaintedSinceStart_0();
            } else if ((this.jouter.totalLoaded > (size / 12))) {
                local progressCanvas = ::ProgressCanvasFactory.getInstance_0();
                progressCanvas.endIfPaintedSinceStart_0();
                this.jouter.endProcessor = ::ImageCache_NotHTMLEndProcessor().jinit_ImageCache_NotHTMLEndProcessor_1(this.jouter);
            }
        }
        

        function jinit_ImageCache_HTMLEndProcessor_1(jouter) {
            ::Processor.jinit_Processor_0.call(this);
            this.initFields_ImageCache_HTMLEndProcessor();
            this.jouter = jouter;
            return this;
        }
}

::ImageCache_FirstProcessor <- class(::Processor) {
    static jclassname = "ImageCache_FirstProcessor";
    static jpackage = "org.allbinary.image";
    static jinterfaces = " ";
    jouter = null;

    function initFields_ImageCache_FirstProcessor() {
            ;
    }
        

        function process_0() {
            this.jouter.firstProcess_0();
        }
        

        function jinit_ImageCache_FirstProcessor_1(jouter) {
            ::Processor.jinit_Processor_0.call(this);
            this.initFields_ImageCache_FirstProcessor();
            this.jouter = jouter;
            return this;
        }
}


