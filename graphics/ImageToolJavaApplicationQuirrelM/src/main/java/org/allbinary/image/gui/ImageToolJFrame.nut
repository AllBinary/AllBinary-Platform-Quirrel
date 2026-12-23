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
// package org.allbinary.image.gui

::ImageToolJFrame <- class(::JFrame) {
    static jclassname = "ImageToolJFrame";
    static jpackage = "org.allbinary.image.gui";
    static jinterfaces = " FileJDialogListenerInterface ";
    logUtil = null;
    commonStrings = null;
    fileJDialog = null;
    imageProcessorInput = null;
    analysisActionJDialog = null;
    analyzeJMenuItem = null;
    blueJLabel = null;
    colorRangeJLabel = null;
    createStripImageJMenuItem = null;
    fileJMenu = null;
    generateSpriteSplitterMenuItem = null;
    generateRotationMenuItem = null;
    generateMirrorSpriteMenuItem = null;
    generateRotationSpriteJMenuItem = null;
    greenJLabel = null;
    jPanel1 = null;
    mainJMenuBar = null;
    maxBlueJTextField = null;
    maxGreenJTextField = null;
    maxJLabel = null;
    maxRedJTextField = null;
    minBlueJTextField = null;
    minGreenJTextField = null;
    minJLabel = null;
    minRedJTextField = null;
    mirrorJMenuItem = null;
    okJButton = null;
    openImageJMenuItem = null;
    processingJMenu = null;
    redJLabel = null;
    scaleImagesJMenuItem = null;
    canvasImagesJMenuItem = null;
    createIconImagesJMenuItem = null;
    titleJLabel = null;

    function initFields_ImageToolJFrame() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
        ;
    }
    function staticGet_imageProcessorInputCompositeInterface() {
        if (!("ImageToolJFrame.imageProcessorInputCompositeInterface" in ::jstatic)) {
            ::jstatic["ImageToolJFrame.imageProcessorInputCompositeInterface"] <- null;
            ::jstatic["ImageToolJFrame.imageProcessorInputCompositeInterface"] <- null;
        }
        return ::jstatic["ImageToolJFrame.imageProcessorInputCompositeInterface"];
    }
    function staticSet_imageProcessorInputCompositeInterface(value) {
        ::jstatic["ImageToolJFrame.imageProcessorInputCompositeInterface"] <- value;
        return value;
    };
    

    function jinit_ImageToolJFrame_0() {
        ::JFrame.jinit_JFrame_0.call(this);
        this.initFields_ImageToolJFrame();
        this.initComponents_0();
        local commonPhoneStrings = ::CommonPhoneStrings.getInstance_0();
        this.setSize_2(640, 480);
        this.getMaxRedJTextField_0().setText_1("255");
        this.getMaxGreenJTextField_0().setText_1("255");
        this.getMaxBlueJTextField_0().setText_1("255");
        this.getMinRedJTextField_0().setText_1(commonPhoneStrings.ZERO);
        this.getMinGreenJTextField_0().setText_1(commonPhoneStrings.ZERO);
        this.getMinBlueJTextField_0().setText_1(commonPhoneStrings.ZERO);
        this.fileJDialog = ::FileJDialog().jinit_FileJDialog_0();
        this.fileJDialog.addFinishedListener_1(this);
        return this;
    }
    

    function initComponents_0() {
        this.analysisActionJDialog = ::JDialog().jinit_JDialog_0();
        this.titleJLabel = ::JLabel().jinit_JLabel_0();
        this.colorRangeJLabel = ::JLabel().jinit_JLabel_0();
        this.redJLabel = ::JLabel().jinit_JLabel_0();
        this.minJLabel = ::JLabel().jinit_JLabel_0();
        this.maxJLabel = ::JLabel().jinit_JLabel_0();
        this.greenJLabel = ::JLabel().jinit_JLabel_0();
        this.blueJLabel = ::JLabel().jinit_JLabel_0();
        this.minRedJTextField = ::JTextField().jinit_JTextField_0();
        this.maxRedJTextField = ::JTextField().jinit_JTextField_0();
        this.maxGreenJTextField = ::JTextField().jinit_JTextField_0();
        this.minBlueJTextField = ::JTextField().jinit_JTextField_0();
        this.maxBlueJTextField = ::JTextField().jinit_JTextField_0();
        this.okJButton = ::JButton().jinit_JButton_0();
        this.minGreenJTextField = ::JTextField().jinit_JTextField_0();
        this.jPanel1 = ::JPanel().jinit_JPanel_0();
        this.mainJMenuBar = ::JMenuBar().jinit_JMenuBar_0();
        this.fileJMenu = ::JMenu().jinit_JMenu_0();
        this.openImageJMenuItem = ::JMenuItem().jinit_JMenuItem_0();
        this.processingJMenu = ::JMenu().jinit_JMenu_0();
        this.analyzeJMenuItem = ::JMenuItem().jinit_JMenuItem_0();
        this.generateSpriteSplitterMenuItem = ::JMenuItem().jinit_JMenuItem_0();
        this.generateRotationMenuItem = ::JMenuItem().jinit_JMenuItem_0();
        this.generateMirrorSpriteMenuItem = ::JMenuItem().jinit_JMenuItem_0();
        this.generateRotationSpriteJMenuItem = ::JMenuItem().jinit_JMenuItem_0();
        this.createStripImageJMenuItem = ::JMenuItem().jinit_JMenuItem_0();
        this.mirrorJMenuItem = ::JMenuItem().jinit_JMenuItem_0();
        this.scaleImagesJMenuItem = ::JMenuItem().jinit_JMenuItem_0();
        this.canvasImagesJMenuItem = ::JMenuItem().jinit_JMenuItem_0();
        this.createIconImagesJMenuItem = ::JMenuItem().jinit_JMenuItem_0();
        this.analysisActionJDialog.setMinimumSize_1(::Dimension().jinit_Dimension_2(350, 250));
        this.titleJLabel.setText_1("              Color At Action Options            ");
        this.colorRangeJLabel.setText_1("Color Range");
        this.redJLabel.setText_1("Red:");
        this.minJLabel.setText_1("Minimum");
        this.maxJLabel.setText_1("Maximum");
        this.greenJLabel.setText_1("Green:");
        this.blueJLabel.setText_1("Blue:");
        this.okJButton.setText_1("OK");
        this.okJButton.addActionListener_1(::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_1().jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_1_1(this));
        local analysisActionJDialogLayout = ::GroupLayout().jinit_GroupLayout_1(this.analysisActionJDialog.getContentPane_0());
        this.analysisActionJDialog.getContentPane_0().setLayout_1(analysisActionJDialogLayout);
        analysisActionJDialogLayout.setHorizontalGroup_1(analysisActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_LEADING()).add_1(analysisActionJDialogLayout.createSequentialGroup_0().addContainerGap_0().add_1(analysisActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_LEADING()).add_1(analysisActionJDialogLayout.createSequentialGroup_0().add_1(analysisActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_LEADING()).add_1(this.blueJLabel).add_1(this.greenJLabel).add_1(this.redJLabel).add_1(this.colorRangeJLabel)).add_3(29, 29, 29).add_1(analysisActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_LEADING()).add_5(::GroupLayout.staticGet_TRAILING(), this.minJLabel, ::GroupLayout.staticGet_DEFAULT_SIZE(), 58, ::Short.staticGet_MAX_VALUE()).add_1(analysisActionJDialogLayout.createParallelGroup_2(::GroupLayout.staticGet_TRAILING(), false).add_2(::GroupLayout.staticGet_LEADING(), this.minBlueJTextField).add_2(::GroupLayout.staticGet_LEADING(), this.minGreenJTextField).add_5(::GroupLayout.staticGet_LEADING(), this.minRedJTextField, ::GroupLayout.staticGet_DEFAULT_SIZE(), 42, ::Short.staticGet_MAX_VALUE()).add_2(::GroupLayout.staticGet_LEADING(), this.okJButton))).addPreferredGap_1(::LayoutStyle.staticGet_RELATED()).add_1(analysisActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_TRAILING()).add_2(::GroupLayout.staticGet_LEADING(), analysisActionJDialogLayout.createSequentialGroup_0().add_1(analysisActionJDialogLayout.createParallelGroup_2(::GroupLayout.staticGet_TRAILING(), false).add_2(::GroupLayout.staticGet_LEADING(), this.maxRedJTextField).add_2(::GroupLayout.staticGet_LEADING(), analysisActionJDialogLayout.createSequentialGroup_0().add_3(1, 1, 1).add_1(analysisActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_LEADING()).add_1(this.maxBlueJTextField).add_4(this.maxGreenJTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), 43, ::GroupLayout.staticGet_PREFERRED_SIZE())))).addPreferredGap_3(::LayoutStyle.staticGet_RELATED(), 17, ::Short.staticGet_MAX_VALUE())).add_5(::GroupLayout.staticGet_LEADING(), this.maxJLabel, ::GroupLayout.staticGet_DEFAULT_SIZE(), 61, ::Short.staticGet_MAX_VALUE())).addContainerGap_0()).add_2(::GroupLayout.staticGet_TRAILING(), analysisActionJDialogLayout.createSequentialGroup_0().add_1(this.titleJLabel).add_3(25, 25, 25)))));
        analysisActionJDialogLayout.setVerticalGroup_1(analysisActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_LEADING()).add_1(analysisActionJDialogLayout.createSequentialGroup_0().add_1(this.titleJLabel).addPreferredGap_1(::LayoutStyle.staticGet_RELATED()).add_1(analysisActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_BASELINE()).add_1(this.minJLabel).add_1(this.colorRangeJLabel).add_1(this.maxJLabel)).addPreferredGap_1(::LayoutStyle.staticGet_RELATED()).add_1(analysisActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_TRAILING()).add_1(this.redJLabel).add_1(analysisActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_BASELINE()).add_4(this.minRedJTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE()).add_4(this.maxRedJTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE()))).addPreferredGap_1(::LayoutStyle.staticGet_RELATED()).add_1(analysisActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_TRAILING()).add_1(this.greenJLabel).add_1(analysisActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_BASELINE()).add_4(this.minGreenJTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE()).add_4(this.maxGreenJTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE()))).addPreferredGap_1(::LayoutStyle.staticGet_RELATED()).add_1(analysisActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_TRAILING()).add_1(this.blueJLabel).add_1(analysisActionJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_BASELINE()).add_4(this.minBlueJTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE()).add_4(this.maxBlueJTextField, ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE()))).add_3(16, 16, 16).add_1(this.okJButton).addContainerGap_2(::GroupLayout.staticGet_DEFAULT_SIZE(), ::Short.staticGet_MAX_VALUE())));
        this.setDefaultCloseOperation_1(::WindowConstants.staticGet_EXIT_ON_CLOSE());
        this.getContentPane_0().setLayout_1(::GridLayout().jinit_GridLayout_2(1, 0));
        this.jPanel1.setLayout_1(::GridLayout().jinit_GridLayout_2(1, 0));
        this.getContentPane_0().add_1(this.jPanel1);
        this.fileJMenu.setText_1("File");
        this.fileJMenu.addActionListener_1(::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_2().jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_2_1(this));
        this.openImageJMenuItem.setText_1("Open");
        this.openImageJMenuItem.addActionListener_1(::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_3().jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_3_1(this));
        this.fileJMenu.add_1(this.openImageJMenuItem);
        this.mainJMenuBar.add_1(this.fileJMenu);
        this.processingJMenu.setText_1("Processing");
        this.processingJMenu.addActionListener_1(::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_4().jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_4_1(this));
        this.analyzeJMenuItem.setText_1("Image Analyze");
        this.analyzeJMenuItem.addActionListener_1(::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_5().jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_5_1(this));
        this.processingJMenu.add_1(this.analyzeJMenuItem);
        this.generateMirrorSpriteMenuItem.setText_1("Mirror Sprite Generator");
        this.generateMirrorSpriteMenuItem.addActionListener_1(::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_6().jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_6_1(this));
        this.processingJMenu.add_1(this.generateMirrorSpriteMenuItem);
        this.generateRotationSpriteJMenuItem.setText_1("Rotation Sprite Generator");
        this.generateRotationSpriteJMenuItem.addActionListener_1(::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_7().jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_7_1(this));
        this.processingJMenu.add_1(this.generateRotationSpriteJMenuItem);
        this.generateSpriteSplitterMenuItem.setText_1("Sprite Splitter Generator");
        this.generateSpriteSplitterMenuItem.addActionListener_1(::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_8().jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_8_1(this));
        this.processingJMenu.add_1(this.generateSpriteSplitterMenuItem);
        this.generateRotationMenuItem.setText_1("Rotate Image Generator");
        this.generateRotationMenuItem.addActionListener_1(::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_9().jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_9_1(this));
        this.processingJMenu.add_1(this.generateRotationMenuItem);
        this.createStripImageJMenuItem.setText_1("Multi Image Unifier");
        this.createStripImageJMenuItem.addActionListener_1(::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_10().jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_10_1(this));
        this.processingJMenu.add_1(this.createStripImageJMenuItem);
        this.mirrorJMenuItem.setText_1("Mirror Image(s)");
        this.mirrorJMenuItem.addActionListener_1(::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_11().jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_11_1(this));
        this.processingJMenu.add_1(this.mirrorJMenuItem);
        this.scaleImagesJMenuItem.setText_1("Scale Image(s)");
        this.scaleImagesJMenuItem.addActionListener_1(::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_12().jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_12_1(this));
        this.processingJMenu.add_1(this.scaleImagesJMenuItem);
        this.canvasImagesJMenuItem.setText_1("Canvas Image(s)");
        this.canvasImagesJMenuItem.addActionListener_1(::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_13().jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_13_1(this));
        this.processingJMenu.add_1(this.canvasImagesJMenuItem);
        this.createIconImagesJMenuItem.setText_1("Create Icon Image(s)");
        this.createIconImagesJMenuItem.addActionListener_1(::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_14().jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_14_1(this));
        this.processingJMenu.add_1(this.createIconImagesJMenuItem);
        this.mainJMenuBar.add_1(this.processingJMenu);
        this.setJMenuBar_1(this.mainJMenuBar);
        this.pack_0();
    }
    

    function createStripImageJMenuItemActionPerformed_1(evt) {
        try {
            local imageUnifierJPanel = ::ImageUnifierJPanel().jinit_ImageUnifierJPanel_1(this.imageProcessorInput);
            this.jPanel1.removeAll_0();
            this.jPanel1.add_1(imageUnifierJPanel);
            this.jPanel1.updateUI_0();
            ::ImageToolJFrame.staticSet_imageProcessorInputCompositeInterface(imageUnifierJPanel);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "createStripImageJMenuItemActionPerformed", e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function okJButtonActionPerformed_1(evt) {
        try {
            this.logUtil.putF_3("Starting", this, "okJButtonActionPerformed");
            local imageAnalysisResultsArray = ::ImageAnalysis.getInstance_0().process_2(this.imageProcessorInput.getBufferedImageArray_0(), this.getColorRangeInterface_0());
            this.jPanel1.removeAll_0();
            this.jPanel1.add_1(::ImageAnalysisResultsJPanel().jinit_ImageAnalysisResultsJPanel_1(imageAnalysisResultsArray));
            this.jPanel1.updateUI_0();
            this.analysisActionJDialog.setVisible_1(false);
            ::ImageToolJFrame.staticSet_imageProcessorInputCompositeInterface(null);
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "okJButtonActionPerformed", e);
            } else {
                throw jcaught1;
            }
        }
    }
    

    function processingJMenuActionPerformed_1(evt) {
    }
    

    function openImageJMenuItemActionPerformed_1(evt) {
        try {
            this.logUtil.putF_3("Starting", this, "openImageJMenuItemActionPerformed");
            this.fileJDialog.setVisible_1(true);
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "openImageJMenuItemActionPerformed", e);
            } else {
                throw jcaught2;
            }
        }
    }
    

    function onFiles_1(files) {
        try {
            this.logUtil.putF_3((("Reading " + ::jstr(files.len())) + " files."), this, "onFiles");
            ::Arrays.sort_2(files, ::ImageToolJFrame_ImageToolJFrame_Anon_onFiles_1().jinit_ImageToolJFrame_ImageToolJFrame_Anon_onFiles_1_0());
            local bufferedImageArray = ::jnewarray(files.len(), null);
            for (local index = 0; (index < files.len()); index++) {
                bufferedImageArray[index] = ::ImageIO.read_1(files[index]);
                if ((bufferedImageArray[index] == null)) {
                    throw ::Exception().jinit_Exception_1(("Unable to read file: " + ::jstr(files[index].getPath_0())));
                }
            }
            this.imageProcessorInput = ::ImageProcessorInput().jinit_ImageProcessorInput_2(files, bufferedImageArray);
            this.fileJDialog.setVisible_1(false);
            if ((::ImageToolJFrame.staticGet_imageProcessorInputCompositeInterface() != null)) {
                ::ImageToolJFrame.staticGet_imageProcessorInputCompositeInterface().setImageProcessorInput_1(this.imageProcessorInput);
            }
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "onFiles", e);
            } else {
                throw jcaught3;
            }
        }
    }
    

    function fileJMenuActionPerformed_1(evt) {
    }
    

    function analyzeJMenuItemActionPerformed_1(evt) {
        try {
            this.logUtil.putF_3("Starting", this, "analyzeJMenuItemActionPerformed");
            this.analysisActionJDialog.setVisible_1(true);
        } catch (jcaught4v) {
            local jcaught4 = ::jcatch(jcaught4v);
            if (::jinstanceof(jcaught4, "Exception")) {
                local e = jcaught4;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "analyzeJMenuItemActionPerformed", e);
            } else {
                throw jcaught4;
            }
        }
    }
    

    function generateRotationSpriteJMenuItemActionPerformed_1(evt) {
        try {
            this.logUtil.putF_3("Starting", this, "generateRotationSpriteJMenuItemActionPerformed");
            local spriteImageJPanel = ::RotationSpriteImageJPanel().jinit_RotationSpriteImageJPanel_1(this.imageProcessorInput);
            this.jPanel1.removeAll_0();
            this.jPanel1.add_1(spriteImageJPanel);
            this.jPanel1.updateUI_0();
            ::ImageToolJFrame.staticSet_imageProcessorInputCompositeInterface(spriteImageJPanel);
        } catch (jcaught5v) {
            local jcaught5 = ::jcatch(jcaught5v);
            if (::jinstanceof(jcaught5, "Exception")) {
                local e = jcaught5;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "generateRotationSpriteJMenuItemActionPerformed", e);
            } else {
                throw jcaught5;
            }
        }
    }
    

    function generateSpriteSplitterMenuItemActionPerformed_1(evt) {
        try {
            this.logUtil.putF_3("Starting", this, "generateRotationSpriteJMenuItemActionPerformed");
            local imageJPanel = ::SpriteSplitterImageJPanel().jinit_SpriteSplitterImageJPanel_1(this.imageProcessorInput);
            this.jPanel1.removeAll_0();
            this.jPanel1.add_1(imageJPanel);
            this.jPanel1.updateUI_0();
            ::ImageToolJFrame.staticSet_imageProcessorInputCompositeInterface(imageJPanel);
        } catch (jcaught6v) {
            local jcaught6 = ::jcatch(jcaught6v);
            if (::jinstanceof(jcaught6, "Exception")) {
                local e = jcaught6;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "generateRotationMenuItemActionPerformed", e);
            } else {
                throw jcaught6;
            }
        }
    }
    

    function generateRotationMenuItemActionPerformed_1(evt) {
        try {
            this.logUtil.putF_3("Starting", this, "generateRotationSpriteJMenuItemActionPerformed");
            local rotationImageJPanel = ::RotationImageJPanel().jinit_RotationImageJPanel_1(this.imageProcessorInput);
            this.jPanel1.removeAll_0();
            this.jPanel1.add_1(rotationImageJPanel);
            this.jPanel1.updateUI_0();
            ::ImageToolJFrame.staticSet_imageProcessorInputCompositeInterface(rotationImageJPanel);
        } catch (jcaught7v) {
            local jcaught7 = ::jcatch(jcaught7v);
            if (::jinstanceof(jcaught7, "Exception")) {
                local e = jcaught7;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "generateRotationMenuItemActionPerformed", e);
            } else {
                throw jcaught7;
            }
        }
    }
    

    function scaleImagesJMenuItemActionPerformed_1(evt) {
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, "scaleImagesJMenuItemActionPerformed");
            local resizeImageJPanel = ::ResizeImageJPanel().jinit_ResizeImageJPanel_1(this.imageProcessorInput);
            this.jPanel1.removeAll_0();
            this.jPanel1.add_1(resizeImageJPanel);
            this.jPanel1.updateUI_0();
            ::ImageToolJFrame.staticSet_imageProcessorInputCompositeInterface(resizeImageJPanel);
        } catch (jcaught8v) {
            local jcaught8 = ::jcatch(jcaught8v);
            if (::jinstanceof(jcaught8, "Exception")) {
                local e = jcaught8;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "scaleImagesJMenuItemActionPerformed", e);
            } else {
                throw jcaught8;
            }
        }
    }
    

    function createIconsJMenuItemActionPerformed_1(evt) {
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, "createIconsJMenuItemActionPerformed");
            local createIconImagesJPanel = ::CreateIconImagesJPanel().jinit_CreateIconImagesJPanel_1(this.imageProcessorInput);
            this.jPanel1.removeAll_0();
            this.jPanel1.add_1(createIconImagesJPanel);
            this.jPanel1.updateUI_0();
            ::ImageToolJFrame.staticSet_imageProcessorInputCompositeInterface(createIconImagesJPanel);
        } catch (jcaught9v) {
            local jcaught9 = ::jcatch(jcaught9v);
            if (::jinstanceof(jcaught9, "Exception")) {
                local e = jcaught9;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "scaleImagesJMenuItemActionPerformed", e);
            } else {
                throw jcaught9;
            }
        }
    }
    

    function canvasImagesJMenuItemActionPerformed_1(evt) {
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, "canvasImagesJMenuItemActionPerformed");
            local resizeImageJPanel = ::CanvasImageJPanel().jinit_CanvasImageJPanel_1(this.imageProcessorInput);
            this.jPanel1.removeAll_0();
            this.jPanel1.add_1(resizeImageJPanel);
            this.jPanel1.updateUI_0();
            ::ImageToolJFrame.staticSet_imageProcessorInputCompositeInterface(resizeImageJPanel);
        } catch (jcaught10v) {
            local jcaught10 = ::jcatch(jcaught10v);
            if (::jinstanceof(jcaught10, "Exception")) {
                local e = jcaught10;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "scaleImagesJMenuItemActionPerformed", e);
            } else {
                throw jcaught10;
            }
        }
    }
    

    function generateMirrorSpriteMenuItemActionPerformed_1(evt) {
        try {
            this.logUtil.putF_3("Starting", this, "generateMirrorSpriteJMenuItemActionPerformed");
            local spriteImageJPanel = ::MirrorSpriteImageJPanel().jinit_MirrorSpriteImageJPanel_1(this.imageProcessorInput);
            this.jPanel1.removeAll_0();
            this.jPanel1.add_1(spriteImageJPanel);
            this.jPanel1.updateUI_0();
            ::ImageToolJFrame.staticSet_imageProcessorInputCompositeInterface(spriteImageJPanel);
        } catch (jcaught11v) {
            local jcaught11 = ::jcatch(jcaught11v);
            if (::jinstanceof(jcaught11, "Exception")) {
                local e = jcaught11;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "generateMirrorSpriteJMenuItemActionPerformed", e);
            } else {
                throw jcaught11;
            }
        }
    }
    

    function mirrorJMenuItemActionPerformed_1(evt) {
        try {
            this.logUtil.putF_3("Starting", this, "generateMirrorJMenuItemActionPerformed");
            local mirrorImageJPanel = ::MirrorImageJPanel().jinit_MirrorImageJPanel_1(this.imageProcessorInput);
            this.jPanel1.removeAll_0();
            this.jPanel1.add_1(mirrorImageJPanel);
            this.jPanel1.updateUI_0();
            ::ImageToolJFrame.staticSet_imageProcessorInputCompositeInterface(mirrorImageJPanel);
        } catch (jcaught12v) {
            local jcaught12 = ::jcatch(jcaught12v);
            if (::jinstanceof(jcaught12, "Exception")) {
                local e = jcaught12;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "generateMirrorJMenuItemActionPerformed", e);
            } else {
                throw jcaught12;
            }
        }
    }
    

    function getColorRangeInterface_0() {
        local colorRangeInterface = ::ColorRange().jinit_ColorRange_0();
        colorRangeInterface.setMinRed_1(::jcall(this.getMinRedJTextField_0().getText_0(), "intValue_0"));
        colorRangeInterface.setMaxRed_1(::jcall(this.getMaxRedJTextField_0().getText_0(), "intValue_0"));
        colorRangeInterface.setMinGreen_1(::jcall(this.getMinGreenJTextField_0().getText_0(), "intValue_0"));
        colorRangeInterface.setMaxGreen_1(::jcall(this.getMaxGreenJTextField_0().getText_0(), "intValue_0"));
        colorRangeInterface.setMinBlue_1(::jcall(this.getMinBlueJTextField_0().getText_0(), "intValue_0"));
        colorRangeInterface.setMaxBlue_1(::jcall(this.getMaxBlueJTextField_0().getText_0(), "intValue_0"));
        return colorRangeInterface;
    }
    

    function getMaxBlueJTextField_0() {
        return this.maxBlueJTextField;
    }
    

    function setMaxBlueJTextField_1(maxBlueJTextField) {
        this.maxBlueJTextField = this.maxBlueJTextField;
    }
    

    function getMaxGreenJTextField_0() {
        return this.maxGreenJTextField;
    }
    

    function setMaxGreenJTextField_1(maxGreenJTextField) {
        this.maxGreenJTextField = this.maxGreenJTextField;
    }
    

    function getMaxRedJTextField_0() {
        return this.maxRedJTextField;
    }
    

    function setMaxRedJTextField_1(maxRedJTextField) {
        this.maxRedJTextField = this.maxRedJTextField;
    }
    

    function getMinBlueJTextField_0() {
        return this.minBlueJTextField;
    }
    

    function setMinBlueJTextField_1(minBlueJTextField) {
        this.minBlueJTextField = this.minBlueJTextField;
    }
    

    function getMinGreenJTextField_0() {
        return this.minGreenJTextField;
    }
    

    function setMinGreenJTextField_1(minGreenJTextField) {
        this.minGreenJTextField = this.minGreenJTextField;
    }
    

    function getMinRedJTextField_0() {
        return this.minRedJTextField;
    }
    

    function setMinRedJTextField_1(minRedJTextField) {
        this.minRedJTextField = this.minRedJTextField;
    }
}

::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_1 <- class(::JObject) {
    static jclassname = "ImageToolJFrame_ImageToolJFrame_Anon_initComponents_1";
    static jpackage = "org.allbinary.image.gui";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_1() {
            ;
    }
        

        function jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_1_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_1();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.okJButtonActionPerformed_1(evt);
        }
}

::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_2 <- class(::JObject) {
    static jclassname = "ImageToolJFrame_ImageToolJFrame_Anon_initComponents_2";
    static jpackage = "org.allbinary.image.gui";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_2() {
            ;
    }
        

        function jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_2_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_2();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.fileJMenuActionPerformed_1(evt);
        }
}

::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_3 <- class(::JObject) {
    static jclassname = "ImageToolJFrame_ImageToolJFrame_Anon_initComponents_3";
    static jpackage = "org.allbinary.image.gui";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_3() {
            ;
    }
        

        function jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_3_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_3();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.openImageJMenuItemActionPerformed_1(evt);
        }
}

::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_4 <- class(::JObject) {
    static jclassname = "ImageToolJFrame_ImageToolJFrame_Anon_initComponents_4";
    static jpackage = "org.allbinary.image.gui";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_4() {
            ;
    }
        

        function jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_4_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_4();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.processingJMenuActionPerformed_1(evt);
        }
}

::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_5 <- class(::JObject) {
    static jclassname = "ImageToolJFrame_ImageToolJFrame_Anon_initComponents_5";
    static jpackage = "org.allbinary.image.gui";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_5() {
            ;
    }
        

        function jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_5_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_5();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.analyzeJMenuItemActionPerformed_1(evt);
        }
}

::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_6 <- class(::JObject) {
    static jclassname = "ImageToolJFrame_ImageToolJFrame_Anon_initComponents_6";
    static jpackage = "org.allbinary.image.gui";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_6() {
            ;
    }
        

        function jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_6_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_6();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.generateMirrorSpriteMenuItemActionPerformed_1(evt);
        }
}

::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_7 <- class(::JObject) {
    static jclassname = "ImageToolJFrame_ImageToolJFrame_Anon_initComponents_7";
    static jpackage = "org.allbinary.image.gui";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_7() {
            ;
    }
        

        function jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_7_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_7();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.generateRotationSpriteJMenuItemActionPerformed_1(evt);
        }
}

::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_8 <- class(::JObject) {
    static jclassname = "ImageToolJFrame_ImageToolJFrame_Anon_initComponents_8";
    static jpackage = "org.allbinary.image.gui";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_8() {
            ;
    }
        

        function jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_8_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_8();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.generateSpriteSplitterMenuItemActionPerformed_1(evt);
        }
}

::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_9 <- class(::JObject) {
    static jclassname = "ImageToolJFrame_ImageToolJFrame_Anon_initComponents_9";
    static jpackage = "org.allbinary.image.gui";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_9() {
            ;
    }
        

        function jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_9_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_9();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.generateRotationMenuItemActionPerformed_1(evt);
        }
}

::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_10 <- class(::JObject) {
    static jclassname = "ImageToolJFrame_ImageToolJFrame_Anon_initComponents_10";
    static jpackage = "org.allbinary.image.gui";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_10() {
            ;
    }
        

        function jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_10_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_10();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.createStripImageJMenuItemActionPerformed_1(evt);
        }
}

::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_11 <- class(::JObject) {
    static jclassname = "ImageToolJFrame_ImageToolJFrame_Anon_initComponents_11";
    static jpackage = "org.allbinary.image.gui";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_11() {
            ;
    }
        

        function jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_11_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_11();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.mirrorJMenuItemActionPerformed_1(evt);
        }
}

::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_12 <- class(::JObject) {
    static jclassname = "ImageToolJFrame_ImageToolJFrame_Anon_initComponents_12";
    static jpackage = "org.allbinary.image.gui";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_12() {
            ;
    }
        

        function jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_12_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_12();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.scaleImagesJMenuItemActionPerformed_1(evt);
        }
}

::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_13 <- class(::JObject) {
    static jclassname = "ImageToolJFrame_ImageToolJFrame_Anon_initComponents_13";
    static jpackage = "org.allbinary.image.gui";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_13() {
            ;
    }
        

        function jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_13_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_13();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.canvasImagesJMenuItemActionPerformed_1(evt);
        }
}

::ImageToolJFrame_ImageToolJFrame_Anon_initComponents_14 <- class(::JObject) {
    static jclassname = "ImageToolJFrame_ImageToolJFrame_Anon_initComponents_14";
    static jpackage = "org.allbinary.image.gui";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_14() {
            ;
    }
        

        function jinit_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_14_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_ImageToolJFrame_ImageToolJFrame_Anon_initComponents_14();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.createIconsJMenuItemActionPerformed_1(evt);
        }
}

::ImageToolJFrame_ImageToolJFrame_Anon_onFiles_1 <- class(::JObject) {
    static jclassname = "ImageToolJFrame_ImageToolJFrame_Anon_onFiles_1";
    static jpackage = "org.allbinary.image.gui";
    static jinterfaces = " Comparator ";

    function initFields_ImageToolJFrame_ImageToolJFrame_Anon_onFiles_1() {
    }
        

        function jinit_ImageToolJFrame_ImageToolJFrame_Anon_onFiles_1_0() {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_ImageToolJFrame_ImageToolJFrame_Anon_onFiles_1();
            return this;
        }
        

        function compare_2(file1, file2) {
            local fileNameIndexValue1 = this.extractIndexNumberIfAnyFromFileName_1(::jcall(file1, "getName_0"));
            local fileNameIndexValue2 = this.extractIndexNumberIfAnyFromFileName_1(::jcall(file2, "getName_0"));
            return ::jint(fileNameIndexValue1 - fileNameIndexValue2);
        }
        

        function extractIndexNumberIfAnyFromFileName_1(name) {
            local i = 0;
            try {
                local start = ::jint(::jcall(name, "lastIndexOf_1", '_') + 1);
                local end = ::jcall(name, "lastIndexOf_1", '.');
                local number = ::jcall(name, "substring_2", start, end);
                i = ::Integer.parseInt_1(number);
            } catch (jcaught13v) {
                local jcaught13 = ::jcatch(jcaught13v);
                if (::jinstanceof(jcaught13, "Exception")) {
                    local e = jcaught13;
                i = 0;
                } else {
                    throw jcaught13;
                }
            }
            return i;
        }
}


