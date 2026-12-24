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
// package org.allbinary.graphics.j2me

::MyFrame <- class(::JFrame) {
    static jclassname = "MyFrame";
    static jpackage = "org.allbinary.graphics.j2me";
    static jinterfaces = " FileJDialogListenerInterface HashMapJDialogListenerInterface KeyListener ";
    static jclinitstate = [0, "MyFrame"];
    logUtil = null;
    commonStrings = null;
    guiLog = null;
    xslHelper = null;
    JAVA_TEMPLATE = null;
    SAVEEXTENSION = null;
    JAVAEXTENSION = null;
    fileJDialog = null;
    rotateJDialog = null;
    animateJButton = null;
    autoDamageJMenuItem = null;
    autoExplodeJMenuItem = null;
    autoGrowJMenuItem = null;
    autoRotateGenerationJMenuItem = null;
    autoSheildMenuItem = null;
    autoShrinkJMenuItem = null;
    centerJMenuItem = null;
    copyJMenuItem1 = null;
    exitJMenuItem = null;
    explodeAllJMenuItem = null;
    exportJMenuItem1 = null;
    fileJMenu = null;
    frameJMenu = null;
    generateJMenu = null;
    insertAfterJMenuItem = null;
    insertBeforeJMenuItem = null;
    jButton1 = null;
    jButton2 = null;
    jButton3 = null;
    jButton4 = null;
    jButton41 = null;
    jButton5 = null;
    jMenu1 = null;
    jMenuItem1 = null;
    jPanel1 = null;
    jTabbedPane = null;
    jToolBar1 = null;
    mainJPanel = null;
    menuJMenuBar = null;
    newJMenuItem = null;
    nextFrameJMenuItem = null;
    objectJMenu = null;
    openJButton = null;
    openJMenuItem = null;
    playJButton = null;
    previousFrameJMenuItem = null;
    removeJMenuItem = null;
    saveAsJMenuItem = null;
    saveJButton = null;
    saveJMenuItem = null;
    statusJPanel = null;
    stopJjButton = null;
    viewJMenu = null;
    zoomInJMenuItem = null;
    zoomOutJMenuItem = null;

    function initFields_MyFrame() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.guiLog = ::GuiLog.getInstance_0();
        this.xslHelper = ::XslHelper.getInstance_0();
        this.JAVA_TEMPLATE = "svgExport.xsl";
        this.SAVEEXTENSION = ".gxml";
        this.JAVAEXTENSION = ".javax";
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
    function staticGet_MAXWORKAREAS() {
        if (!("MyFrame.MAXWORKAREAS" in ::jstatic)) ::jstatic["MyFrame.MAXWORKAREAS"] <- 10;
        return ::jstatic["MyFrame.MAXWORKAREAS"];
    }
    function staticSet_MAXWORKAREAS(value) {
        if (::MyFrame.jclinitstate[0] != 3) ::jclinit(::MyFrame);
        ::jstatic["MyFrame.MAXWORKAREAS"] <- value;
        return value;
    };
    function staticGet_numberOfWorkAreas() {
        if (::MyFrame.jclinitstate[0] != 3) {
            ::jclinit(::MyFrame);
            if (!("MyFrame.numberOfWorkAreas" in ::jstatic)) {
                ::jstatic["MyFrame.numberOfWorkAreas"] <- 0;
                ::jstatic["MyFrame.numberOfWorkAreas"] <- 0;
            }
        }
        return ::jstatic["MyFrame.numberOfWorkAreas"];
    }
    function staticSet_numberOfWorkAreas(value) {
        if (::MyFrame.jclinitstate[0] != 3) ::jclinit(::MyFrame);
        ::jstatic["MyFrame.numberOfWorkAreas"] <- value;
        return value;
    };
    function staticGet_PATH() {
        if (!("MyFrame.PATH" in ::jstatic)) ::jstatic["MyFrame.PATH"] <- "G:/mnt/bc/mydev/work/graphics/AllBinaryGraphicsJavaApplication";
        return ::jstatic["MyFrame.PATH"];
    }
    function staticSet_PATH(value) {
        if (::MyFrame.jclinitstate[0] != 3) ::jclinit(::MyFrame);
        ::jstatic["MyFrame.PATH"] <- value;
        return value;
    };
    function staticGet_SAVE_PATH() {
        if (::MyFrame.jclinitstate[0] != 3) {
            ::jclinit(::MyFrame);
            if (!("MyFrame.SAVE_PATH" in ::jstatic)) {
                ::jstatic["MyFrame.SAVE_PATH"] <- null;
                ::jstatic["MyFrame.SAVE_PATH"] <- (::MyFrame.staticGet_PATH() + "/save");
            }
        }
        return ::jstatic["MyFrame.SAVE_PATH"];
    }
    function staticSet_SAVE_PATH(value) {
        if (::MyFrame.jclinitstate[0] != 3) ::jclinit(::MyFrame);
        ::jstatic["MyFrame.SAVE_PATH"] <- value;
        return value;
    };
    function staticGet_TEMPLATE_EXPORT_PATH() {
        if (::MyFrame.jclinitstate[0] != 3) {
            ::jclinit(::MyFrame);
            if (!("MyFrame.TEMPLATE_EXPORT_PATH" in ::jstatic)) {
                ::jstatic["MyFrame.TEMPLATE_EXPORT_PATH"] <- null;
                ::jstatic["MyFrame.TEMPLATE_EXPORT_PATH"] <- (::MyFrame.staticGet_PATH() + "/templates/export");
            }
        }
        return ::jstatic["MyFrame.TEMPLATE_EXPORT_PATH"];
    }
    function staticSet_TEMPLATE_EXPORT_PATH(value) {
        if (::MyFrame.jclinitstate[0] != 3) ::jclinit(::MyFrame);
        ::jstatic["MyFrame.TEMPLATE_EXPORT_PATH"] <- value;
        return value;
    };
    function staticGet_statusJLabel() {
        if (::MyFrame.jclinitstate[0] != 3) {
            ::jclinit(::MyFrame);
            if (!("MyFrame.statusJLabel" in ::jstatic)) {
                ::jstatic["MyFrame.statusJLabel"] <- null;
                ::jstatic["MyFrame.statusJLabel"] <- null;
            }
        }
        return ::jstatic["MyFrame.statusJLabel"];
    }
    function staticSet_statusJLabel(value) {
        if (::MyFrame.jclinitstate[0] != 3) ::jclinit(::MyFrame);
        ::jstatic["MyFrame.statusJLabel"] <- value;
        return value;
    };

    function jstaticinit() {
        ::jstaticfields(::MyFrame, ["MAXWORKAREAS", "numberOfWorkAreas", "PATH", "SAVE_PATH", "TEMPLATE_EXPORT_PATH", "statusJLabel"]);
    }
    

    function jinit_MyFrame_0() {
        if (::MyFrame.jclinitstate[0] != 3) ::jclinit(::MyFrame);
        ::JFrame.jinit_JFrame_0.call(this);
        this.initFields_MyFrame();
        this.initComponents_0();
        this.setSize_1(::Dimension().jinit_Dimension_2(550, 400));
        this.mainJPanel.setSize_1(::Dimension().jinit_Dimension_2(550, 400));
        this.jTabbedPane.setSize_1(::Dimension().jinit_Dimension_2(550, 400));
        this.fileJDialog = ::FileJDialog().jinit_FileJDialog_0();
        this.fileJDialog.addFinishedListener_1(this);
        this.rotateJDialog = ::RotateJDialog().jinit_RotateJDialog_2(this, false);
        return this;
    }
    

    function initComponents_0() {
        this.jToolBar1 = ::JToolBar().jinit_JToolBar_0();
        this.jButton2 = ::JButton().jinit_JButton_0();
        this.saveJButton = ::JButton().jinit_JButton_0();
        this.jButton1 = ::JButton().jinit_JButton_0();
        this.openJButton = ::JButton().jinit_JButton_0();
        this.jButton3 = ::JButton().jinit_JButton_0();
        this.jButton4 = ::JButton().jinit_JButton_0();
        this.jButton41 = ::JButton().jinit_JButton_0();
        this.jButton5 = ::JButton().jinit_JButton_0();
        this.animateJButton = ::JButton().jinit_JButton_0();
        this.playJButton = ::JButton().jinit_JButton_0();
        this.stopJjButton = ::JButton().jinit_JButton_0();
        this.jPanel1 = ::JPanel().jinit_JPanel_0();
        this.mainJPanel = ::JPanel().jinit_JPanel_0();
        this.jTabbedPane = ::JTabbedPane().jinit_JTabbedPane_0();
        this.statusJPanel = ::JPanel().jinit_JPanel_0();
        ::MyFrame.staticSet_statusJLabel(::JLabel().jinit_JLabel_0());
        this.menuJMenuBar = ::JMenuBar().jinit_JMenuBar_0();
        this.fileJMenu = ::JMenu().jinit_JMenu_0();
        this.newJMenuItem = ::JMenuItem().jinit_JMenuItem_0();
        this.openJMenuItem = ::JMenuItem().jinit_JMenuItem_0();
        this.saveJMenuItem = ::JMenuItem().jinit_JMenuItem_0();
        this.saveAsJMenuItem = ::JMenuItem().jinit_JMenuItem_0();
        this.exportJMenuItem1 = ::JMenuItem().jinit_JMenuItem_0();
        this.exitJMenuItem = ::JMenuItem().jinit_JMenuItem_0();
        this.viewJMenu = ::JMenu().jinit_JMenu_0();
        this.zoomInJMenuItem = ::JMenuItem().jinit_JMenuItem_0();
        this.zoomOutJMenuItem = ::JMenuItem().jinit_JMenuItem_0();
        this.objectJMenu = ::JMenu().jinit_JMenu_0();
        this.explodeAllJMenuItem = ::JMenuItem().jinit_JMenuItem_0();
        this.frameJMenu = ::JMenu().jinit_JMenu_0();
        this.previousFrameJMenuItem = ::JMenuItem().jinit_JMenuItem_0();
        this.nextFrameJMenuItem = ::JMenuItem().jinit_JMenuItem_0();
        this.removeJMenuItem = ::JMenuItem().jinit_JMenuItem_0();
        this.copyJMenuItem1 = ::JMenuItem().jinit_JMenuItem_0();
        this.insertAfterJMenuItem = ::JMenuItem().jinit_JMenuItem_0();
        this.insertBeforeJMenuItem = ::JMenuItem().jinit_JMenuItem_0();
        this.generateJMenu = ::JMenu().jinit_JMenu_0();
        this.centerJMenuItem = ::JMenuItem().jinit_JMenuItem_0();
        this.autoDamageJMenuItem = ::JMenuItem().jinit_JMenuItem_0();
        this.autoExplodeJMenuItem = ::JMenuItem().jinit_JMenuItem_0();
        this.autoGrowJMenuItem = ::JMenuItem().jinit_JMenuItem_0();
        this.jMenuItem1 = ::JMenuItem().jinit_JMenuItem_0();
        this.autoRotateGenerationJMenuItem = ::JMenuItem().jinit_JMenuItem_0();
        this.autoSheildMenuItem = ::JMenuItem().jinit_JMenuItem_0();
        this.autoShrinkJMenuItem = ::JMenuItem().jinit_JMenuItem_0();
        this.jMenu1 = ::JMenu().jinit_JMenu_0();
        this.addWindowListener_1(::MyFrame_MyFrame_Anon_initComponents_1().jinit_MyFrame_MyFrame_Anon_initComponents_1_1(this));
        this.jButton2.setText_1("New");
        this.jButton2.addActionListener_1(::MyFrame_MyFrame_Anon_initComponents_2().jinit_MyFrame_MyFrame_Anon_initComponents_2_1(this));
        this.jToolBar1.add_1(this.jButton2);
        this.saveJButton.setText_1("Save");
        this.saveJButton.addActionListener_1(::MyFrame_MyFrame_Anon_initComponents_3().jinit_MyFrame_MyFrame_Anon_initComponents_3_1(this));
        this.jToolBar1.add_1(this.saveJButton);
        this.jButton1.setText_1("Export");
        this.jButton1.addActionListener_1(::MyFrame_MyFrame_Anon_initComponents_4().jinit_MyFrame_MyFrame_Anon_initComponents_4_1(this));
        this.jToolBar1.add_1(this.jButton1);
        this.openJButton.setText_1("Open");
        this.openJButton.addActionListener_1(::MyFrame_MyFrame_Anon_initComponents_5().jinit_MyFrame_MyFrame_Anon_initComponents_5_1(this));
        this.jToolBar1.add_1(this.openJButton);
        this.jButton3.setText_1("Copy");
        this.jToolBar1.add_1(this.jButton3);
        this.jButton4.setText_1("Insert Before");
        this.jToolBar1.add_1(this.jButton4);
        this.jButton41.setText_1("Insert After");
        this.jToolBar1.add_1(this.jButton41);
        this.jButton5.setText_1("Delete");
        this.jToolBar1.add_1(this.jButton5);
        this.animateJButton.setText_1("AnimateEdit");
        this.jToolBar1.add_1(this.animateJButton);
        this.playJButton.setText_1("Play");
        this.playJButton.addMouseListener_1(::MyFrame_MyFrame_Anon_initComponents_6().jinit_MyFrame_MyFrame_Anon_initComponents_6_1(this));
        this.jToolBar1.add_1(this.playJButton);
        this.stopJjButton.setText_1("Stop");
        this.stopJjButton.addMouseListener_1(::MyFrame_MyFrame_Anon_initComponents_7().jinit_MyFrame_MyFrame_Anon_initComponents_7_1(this));
        this.jToolBar1.add_1(this.stopJjButton);
        this.getContentPane_0().add_2(this.jToolBar1, ::BorderLayout.staticGet_NORTH());
        this.jPanel1.setLayout_1(::GridLayout().jinit_GridLayout_2(1, 0));
        this.mainJPanel.setLayout_1(::GridLayout().jinit_GridLayout_2(1, 0));
        this.jTabbedPane.setMinimumSize_1(::Dimension().jinit_Dimension_2(550, 400));
        this.jTabbedPane.addChangeListener_1(::MyFrame_MyFrame_Anon_initComponents_8().jinit_MyFrame_MyFrame_Anon_initComponents_8_1(this));
        this.mainJPanel.add_1(this.jTabbedPane);
        this.jPanel1.add_1(this.mainJPanel);
        this.getContentPane_0().add_2(this.jPanel1, ::jinheritedstatic(::BorderLayout, "CENTER"));
        this.statusJPanel.setLayout_1(::GridLayout().jinit_GridLayout_2(1, 0));
        ::MyFrame.staticGet_statusJLabel().setText_1("Status Bar");
        this.statusJPanel.add_1(::MyFrame.staticGet_statusJLabel());
        this.getContentPane_0().add_2(this.statusJPanel, ::BorderLayout.staticGet_SOUTH());
        this.fileJMenu.setText_1("File");
        this.fileJMenu.addActionListener_1(::MyFrame_MyFrame_Anon_initComponents_9().jinit_MyFrame_MyFrame_Anon_initComponents_9_1(this));
        this.newJMenuItem.setText_1("New");
        this.newJMenuItem.addActionListener_1(::MyFrame_MyFrame_Anon_initComponents_10().jinit_MyFrame_MyFrame_Anon_initComponents_10_1(this));
        this.fileJMenu.add_1(this.newJMenuItem);
        this.openJMenuItem.setText_1("Open");
        this.openJMenuItem.addActionListener_1(::MyFrame_MyFrame_Anon_initComponents_11().jinit_MyFrame_MyFrame_Anon_initComponents_11_1(this));
        this.fileJMenu.add_1(this.openJMenuItem);
        this.saveJMenuItem.setText_1("Save");
        this.saveJMenuItem.addMouseListener_1(::MyFrame_MyFrame_Anon_initComponents_12().jinit_MyFrame_MyFrame_Anon_initComponents_12_1(this));
        this.fileJMenu.add_1(this.saveJMenuItem);
        this.saveAsJMenuItem.setText_1("SaveAs");
        this.fileJMenu.add_1(this.saveAsJMenuItem);
        this.exportJMenuItem1.setText_1("Export");
        this.exportJMenuItem1.addActionListener_1(::MyFrame_MyFrame_Anon_initComponents_13().jinit_MyFrame_MyFrame_Anon_initComponents_13_1(this));
        this.fileJMenu.add_1(this.exportJMenuItem1);
        this.exitJMenuItem.setText_1("Exit");
        this.exitJMenuItem.addActionListener_1(::MyFrame_MyFrame_Anon_initComponents_14().jinit_MyFrame_MyFrame_Anon_initComponents_14_1(this));
        this.fileJMenu.add_1(this.exitJMenuItem);
        this.menuJMenuBar.add_1(this.fileJMenu);
        this.viewJMenu.setText_1("View");
        this.zoomInJMenuItem.setText_1("Zoom In");
        this.zoomInJMenuItem.addMouseListener_1(::MyFrame_MyFrame_Anon_initComponents_15().jinit_MyFrame_MyFrame_Anon_initComponents_15_1(this));
        this.viewJMenu.add_1(this.zoomInJMenuItem);
        this.zoomOutJMenuItem.setText_1("Zoom Out");
        this.zoomOutJMenuItem.addMouseListener_1(::MyFrame_MyFrame_Anon_initComponents_16().jinit_MyFrame_MyFrame_Anon_initComponents_16_1(this));
        this.viewJMenu.add_1(this.zoomOutJMenuItem);
        this.menuJMenuBar.add_1(this.viewJMenu);
        this.objectJMenu.setText_1("Objects");
        this.explodeAllJMenuItem.setText_1("Explode All");
        this.explodeAllJMenuItem.addMouseListener_1(::MyFrame_MyFrame_Anon_initComponents_17().jinit_MyFrame_MyFrame_Anon_initComponents_17_1(this));
        this.objectJMenu.add_1(this.explodeAllJMenuItem);
        this.menuJMenuBar.add_1(this.objectJMenu);
        this.frameJMenu.setText_1("Frame");
        this.frameJMenu.addActionListener_1(::MyFrame_MyFrame_Anon_initComponents_18().jinit_MyFrame_MyFrame_Anon_initComponents_18_1(this));
        this.previousFrameJMenuItem.setText_1("Previous");
        this.frameJMenu.add_1(this.previousFrameJMenuItem);
        this.nextFrameJMenuItem.setText_1(::CommonLabels.getInstance_0().NEXT);
        this.frameJMenu.add_1(this.nextFrameJMenuItem);
        this.removeJMenuItem.setText_1("Remove");
        this.frameJMenu.add_1(this.removeJMenuItem);
        this.copyJMenuItem1.setText_1("Copy");
        this.frameJMenu.add_1(this.copyJMenuItem1);
        this.insertAfterJMenuItem.setText_1("Ins After");
        this.frameJMenu.add_1(this.insertAfterJMenuItem);
        this.insertBeforeJMenuItem.setText_1("Ins Before");
        this.frameJMenu.add_1(this.insertBeforeJMenuItem);
        this.menuJMenuBar.add_1(this.frameJMenu);
        this.generateJMenu.setText_1("Generate");
        this.centerJMenuItem.setText_1("Center");
        this.centerJMenuItem.addActionListener_1(::MyFrame_MyFrame_Anon_initComponents_19().jinit_MyFrame_MyFrame_Anon_initComponents_19_1(this));
        this.generateJMenu.add_1(this.centerJMenuItem);
        this.autoDamageJMenuItem.setText_1("Damage");
        this.generateJMenu.add_1(this.autoDamageJMenuItem);
        this.autoExplodeJMenuItem.setText_1("Explode");
        this.autoExplodeJMenuItem.addMouseListener_1(::MyFrame_MyFrame_Anon_initComponents_20().jinit_MyFrame_MyFrame_Anon_initComponents_20_1(this));
        this.generateJMenu.add_1(this.autoExplodeJMenuItem);
        this.autoGrowJMenuItem.setText_1("Grow");
        this.generateJMenu.add_1(this.autoGrowJMenuItem);
        this.jMenuItem1.setText_1("Mirror");
        this.jMenuItem1.addActionListener_1(::MyFrame_MyFrame_Anon_initComponents_21().jinit_MyFrame_MyFrame_Anon_initComponents_21_1(this));
        this.generateJMenu.add_1(this.jMenuItem1);
        this.autoRotateGenerationJMenuItem.setText_1("Rotate");
        this.autoRotateGenerationJMenuItem.addMouseListener_1(::MyFrame_MyFrame_Anon_initComponents_22().jinit_MyFrame_MyFrame_Anon_initComponents_22_1(this));
        this.generateJMenu.add_1(this.autoRotateGenerationJMenuItem);
        this.autoSheildMenuItem.setText_1("Shield");
        this.generateJMenu.add_1(this.autoSheildMenuItem);
        this.autoShrinkJMenuItem.setText_1("Shrink");
        this.generateJMenu.add_1(this.autoShrinkJMenuItem);
        this.menuJMenuBar.add_1(this.generateJMenu);
        this.jMenu1.setText_1("Help");
        this.menuJMenuBar.add_1(this.jMenu1);
        this.setJMenuBar_1(this.menuJMenuBar);
        this.pack_0();
    }
    

    function explodeAllJMenuItemMousePressed_1(evt) {
        try {
            ::MyCanvasEventService.fire_1(::MyCanvasEvent().jinit_MyCanvasEvent_1(::MyCanvasEventSource().jinit_MyCanvasEventSource_2(::MyCanvasEventService.staticGet_EXPLODE(), null)));
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "explodeAllJMenuItemMousePressed", e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function autoExplodeJMenuItemMousePressed_1(evt) {
        try {
            ::MyCanvasEventService.fire_1(::MyCanvasEvent().jinit_MyCanvasEvent_1(::MyCanvasEventSource().jinit_MyCanvasEventSource_2(::MyCanvasEventService.staticGet_AUTOEXPLODE(), null)));
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "autoExplodeJMenuItemMousePressed", e);
            } else {
                throw jcaught1;
            }
        }
    }
    

    function stopJjButtonMousePressed_1(evt) {
        this.getSelectedWorkArea_0().stop_0();
    }
    

    function playJButtonMousePressed_1(evt) {
        this.getSelectedWorkArea_0().play_0();
    }
    

    function autoRotateGenerationJMenuItemMousePressed_1(evt) {
        this.rotateJDialog.setVisible_1(true);
    }
    

    function zoomOutJMenuItemMousePressed_1(evt) {
        this.getSelectedWorkArea_0().changeZoom_1(::jint(-1));
    }
    

    function zoomInJMenuItemMousePressed_1(evt) {
        this.getSelectedWorkArea_0().changeZoom_1(1);
    }
    

    function openJMenuItemActionPerformed_1(evt) {
        this.openGraphics_0();
    }
    

    function exportJMenuItem1ActionPerformed_1(evt) {
        this.export_0();
    }
    

    function saveJMenuItemMousePressed_1(evt) {
        this.save_0();
    }
    

    function jTabbedPaneStateChanged_1(evt) {
        this.updateSelectedWorkArea_0();
    }
    

    function frameJMenuActionPerformed_1(evt) {
    }
    

    function exitJMenuItemActionPerformed_1(evt) {
        ::System.exit_1(0);
    }
    

    function newJMenuItemActionPerformed_1(evt) {
        this.newGraphics_0();
    }
    

    function fileJMenuActionPerformed_1(evt) {
    }
    

    function exitForm_1(evt) {
        ::System.exit_1(0);
    }
    

    function openJButtonActionPerformed_1(evt) {
        this.openGraphics_0();
    }
    

    function jButton2ActionPerformed_1(evt) {
        this.newGraphics_0();
    }
    

    function centerJMenuItemActionPerformed_1(evt) {
        try {
            ::MyCanvasEventService.fire_1(::MyCanvasEvent().jinit_MyCanvasEvent_1(::MyCanvasEventSource().jinit_MyCanvasEventSource_2(::MyCanvasEventService.staticGet_CENTER(), null)));
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "centerJMenuItemActionPerformed", e);
            } else {
                throw jcaught2;
            }
        }
    }
    

    function saveJButtonActionPerformed_1(evt) {
        this.save_0();
    }
    

    function jButton1ActionPerformed_1(evt) {
        this.export_0();
    }
    

    function jMenuItem1ActionPerformed_1(evt) {
        try {
            this.getSelectedWorkArea_0().autoMirror_0();
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "centerJMenuItemActionPerformed", e);
            } else {
                throw jcaught3;
            }
        }
    }
    

    function onFiles_1(files) {
        try {
            this.logUtil.putF_3(("Reading: " + ::jstr(files)), this, "onFiles");
            for (local index = 0; (index < files.len()); index++) {
                local document = ::DomHelper.getInstance_0().createDocument_1(files[index]);
                local workAreaJPanel = ::WorkAreaJPanel().jinit_WorkAreaJPanel_2(::WorkAreaDom().jinit_WorkAreaDom_1(document), this.getSize_0());
                workAreaJPanel.setLayout_1(::GridLayout().jinit_GridLayout_2(1, 1));
                this.add_1(workAreaJPanel);
            }
            this.fileJDialog.setVisible_1(false);
        } catch (jcaught4v) {
            local jcaught4 = ::jcatch(jcaught4v);
            if (::jinstanceof(jcaught4, "Exception")) {
                local e = jcaught4;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "onFiles", e);
            } else {
                throw jcaught4;
            }
        }
    }
    

    function newGraphics_0() {
        try {
            local newName = ("graphic" + ::jstr(::MyFrame.staticGet_numberOfWorkAreas()));
            local dim = this.getSize_0();
            local newDialog = ::NewWorkAreaJDialog().jinit_NewWorkAreaJDialog_4(this, false, dim, newName);
        } catch (jcaught5v) {
            local jcaught5 = ::jcatch(jcaught5v);
            if (::jinstanceof(jcaught5, "Exception")) {
                local e = jcaught5;
            if (::LOGGING.contains_1(::LOGGING.staticGet_MENUEVENT())) {
                this.guiLog.put_4(this.commonStrings.EXCEPTION, this, "newJMenuItemActionPerformed", e);
            }
            } else {
                throw jcaught5;
            }
        }
    }
    

    function openGraphics_0() {
        try {
            this.logUtil.putF_3("Starting", this, "openImageJMenuItemActionPerformed");
            this.fileJDialog.setVisible_1(true);
        } catch (jcaught6v) {
            local jcaught6 = ::jcatch(jcaught6v);
            if (::jinstanceof(jcaught6, "Exception")) {
                local e = jcaught6;
            if (::LOGGING.contains_1(::LOGGING.staticGet_MENUEVENT())) {
                this.guiLog.put_4(this.commonStrings.EXCEPTION, this, "open", e);
            }
            } else {
                throw jcaught6;
            }
        }
    }
    

    function export_0() {
        try {
            local workAreaJPanel = this.jTabbedPane.getSelectedComponent_0();
            local file = ::File().jinit_File_1((((::MyFrame.staticGet_SAVE_PATH() + "/") + ::jcall(workAreaJPanel, "getName_0")) + this.JAVAEXTENSION));
            local document = workAreaJPanel.toDocument_0();
            this.logUtil.putF_3(("Export: " + ::jcall(::DomHelper.getInstance_0(), "toString_1", document)), this, "exportJMenuItem1ActionPerformed");
            this.xslHelper.export_3(file, ((::MyFrame.staticGet_TEMPLATE_EXPORT_PATH() + "/") + this.JAVA_TEMPLATE), document);
        } catch (jcaught7v) {
            local jcaught7 = ::jcatch(jcaught7v);
            if (::jinstanceof(jcaught7, "Exception")) {
                local e = jcaught7;
            if (::LOGGING.contains_1(::LOGGING.staticGet_MENUEVENT())) {
                this.guiLog.put_4(this.commonStrings.EXCEPTION, this, "export", e);
            }
            } else {
                throw jcaught7;
            }
        }
    }
    

    function save_0() {
        try {
            local workAreaJPanel = this.jTabbedPane.getSelectedComponent_0();
            ::DomHelper.getInstance_0().save_2(::File().jinit_File_1((((::MyFrame.staticGet_SAVE_PATH() + "/") + ::jcall(workAreaJPanel, "getName_0")) + this.SAVEEXTENSION)), workAreaJPanel.toDocument_0());
        } catch (jcaught8v) {
            local jcaught8 = ::jcatch(jcaught8v);
            if (::jinstanceof(jcaught8, "Exception")) {
                local e = jcaught8;
            if (::LOGGING.contains_1(::LOGGING.staticGet_MENUEVENT())) {
                this.guiLog.put_4(this.commonStrings.EXCEPTION, this, this.commonStrings.SAVE, e);
            }
            } else {
                throw jcaught8;
            }
        }
    }
    

    function onHashMap_1(hashMap) {
        local angleIncrementInteger = hashMap.get_1(::Integer.valueOf_1(0));
        local totalRotationInteger = hashMap.get_1(::Integer.valueOf_1(1));
        this.getSelectedWorkArea_0().autoRotate_2(::jcall(angleIncrementInteger, "intValue_0"), ::jcall(totalRotationInteger, "intValue_0"));
    }
    

    function getSelectedWorkArea_0() {
        return this.jTabbedPane.getSelectedComponent_0();
    }
    

    function updateSelectedWorkArea_0() {
        local numberOfTabs = this.jTabbedPane.getTabCount_0();
        for (local index = 0; (index < numberOfTabs); index++) {
            local workAreaJPanel = this.jTabbedPane.getComponentAt_1(index);
            workAreaJPanel.deselect_0();
        }
        local workAreaJPanel = this.jTabbedPane.getSelectedComponent_0();
        if ((workAreaJPanel != null)) {
            workAreaJPanel.select_0();
        }
    }
    

    function add_1(newCanvasInterface) {
        try {
            ::MyFrame.staticSet_numberOfWorkAreas(::jint(::MyFrame.staticGet_numberOfWorkAreas() + 1));
            if ((::MyFrame.staticGet_numberOfWorkAreas() == ::MyFrame.staticGet_MAXWORKAREAS())) {
                throw ::Exception().jinit_Exception_0();
            }
            this.jTabbedPane.addTab_2(::jcall(newCanvasInterface, "getName_0"), newCanvasInterface);
            this.jTabbedPane.setSelectedComponent_1(newCanvasInterface);
            local animationThread = ::Thread().jinit_Thread_1(newCanvasInterface);
            animationThread.start_0();
            this.updateSelectedWorkArea_0();
        } catch (jcaught9v) {
            local jcaught9 = ::jcatch(jcaught9v);
            if (::jinstanceof(jcaught9, "Exception")) {
                local e = jcaught9;
            if (::LOGGING.contains_1(::LOGGING.staticGet_GRAPHICSCREATION())) {
                this.guiLog.put_4(this.commonStrings.EXCEPTION, this, "addNewCanvas", e);
            }
            } else {
                throw jcaught9;
            }
        }
    }
    

    function keyPressed_1(keyEvent) {
        this.getSelectedWorkArea_0().keyPressed_1(keyEvent);
    }
    

    function keyReleased_1(keyEvent) {
    }
    

    function keyTyped_1(keyEvent) {
    }
    

    function main_1(args) {
        if (::MyFrame.jclinitstate[0] != 3) ::jclinit(::MyFrame);
        try {
            ::AngleFactory.getInstance_0();
            ::SmallIntegerSingletonFactory.getInstance_0().init_0();
            ::MyFrame().jinit_MyFrame_0().show_0();
        } catch (jcaught10v) {
            local jcaught10 = ::jcatch(jcaught10v);
            if (::jinstanceof(jcaught10, "Exception")) {
                local e = jcaught10;
            local logUtil = ::LogUtil.getInstance_0();
            logUtil.put_4(::CommonStrings.getInstance_0().EXCEPTION, null, "main", e);
            } else {
                throw jcaught10;
            }
        }
    }
}

::MyFrame_MyFrame_Anon_initComponents_1 <- class(::WindowAdapter) {
    static jclassname = "MyFrame_MyFrame_Anon_initComponents_1";
    static jpackage = "org.allbinary.graphics.j2me";
    static jinterfaces = " ";
    jouter = null;

    function initFields_MyFrame_MyFrame_Anon_initComponents_1() {
            ;
    }
        

        function jinit_MyFrame_MyFrame_Anon_initComponents_1_1(jouter) {
            ::WindowAdapter.jinit_WindowAdapter_0.call(this);
            this.initFields_MyFrame_MyFrame_Anon_initComponents_1();
            this.jouter = jouter;
            return this;
        }
        

        function windowClosing_1(evt) {
            this.jouter.exitForm_1(evt);
        }
}

::MyFrame_MyFrame_Anon_initComponents_2 <- class(::JObject) {
    static jclassname = "MyFrame_MyFrame_Anon_initComponents_2";
    static jpackage = "org.allbinary.graphics.j2me";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_MyFrame_MyFrame_Anon_initComponents_2() {
            ;
    }
        

        function jinit_MyFrame_MyFrame_Anon_initComponents_2_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_MyFrame_MyFrame_Anon_initComponents_2();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.jButton2ActionPerformed_1(evt);
        }
}

::MyFrame_MyFrame_Anon_initComponents_3 <- class(::JObject) {
    static jclassname = "MyFrame_MyFrame_Anon_initComponents_3";
    static jpackage = "org.allbinary.graphics.j2me";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_MyFrame_MyFrame_Anon_initComponents_3() {
            ;
    }
        

        function jinit_MyFrame_MyFrame_Anon_initComponents_3_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_MyFrame_MyFrame_Anon_initComponents_3();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.saveJButtonActionPerformed_1(evt);
        }
}

::MyFrame_MyFrame_Anon_initComponents_4 <- class(::JObject) {
    static jclassname = "MyFrame_MyFrame_Anon_initComponents_4";
    static jpackage = "org.allbinary.graphics.j2me";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_MyFrame_MyFrame_Anon_initComponents_4() {
            ;
    }
        

        function jinit_MyFrame_MyFrame_Anon_initComponents_4_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_MyFrame_MyFrame_Anon_initComponents_4();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.jButton1ActionPerformed_1(evt);
        }
}

::MyFrame_MyFrame_Anon_initComponents_5 <- class(::JObject) {
    static jclassname = "MyFrame_MyFrame_Anon_initComponents_5";
    static jpackage = "org.allbinary.graphics.j2me";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_MyFrame_MyFrame_Anon_initComponents_5() {
            ;
    }
        

        function jinit_MyFrame_MyFrame_Anon_initComponents_5_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_MyFrame_MyFrame_Anon_initComponents_5();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.openJButtonActionPerformed_1(evt);
        }
}

::MyFrame_MyFrame_Anon_initComponents_6 <- class(::MouseAdapter) {
    static jclassname = "MyFrame_MyFrame_Anon_initComponents_6";
    static jpackage = "org.allbinary.graphics.j2me";
    static jinterfaces = " ";
    jouter = null;

    function initFields_MyFrame_MyFrame_Anon_initComponents_6() {
            ;
    }
        

        function jinit_MyFrame_MyFrame_Anon_initComponents_6_1(jouter) {
            ::MouseAdapter.jinit_MouseAdapter_0.call(this);
            this.initFields_MyFrame_MyFrame_Anon_initComponents_6();
            this.jouter = jouter;
            return this;
        }
        

        function mousePressed_1(evt) {
            this.jouter.playJButtonMousePressed_1(evt);
        }
}

::MyFrame_MyFrame_Anon_initComponents_7 <- class(::MouseAdapter) {
    static jclassname = "MyFrame_MyFrame_Anon_initComponents_7";
    static jpackage = "org.allbinary.graphics.j2me";
    static jinterfaces = " ";
    jouter = null;

    function initFields_MyFrame_MyFrame_Anon_initComponents_7() {
            ;
    }
        

        function jinit_MyFrame_MyFrame_Anon_initComponents_7_1(jouter) {
            ::MouseAdapter.jinit_MouseAdapter_0.call(this);
            this.initFields_MyFrame_MyFrame_Anon_initComponents_7();
            this.jouter = jouter;
            return this;
        }
        

        function mousePressed_1(evt) {
            this.jouter.stopJjButtonMousePressed_1(evt);
        }
}

::MyFrame_MyFrame_Anon_initComponents_8 <- class(::JObject) {
    static jclassname = "MyFrame_MyFrame_Anon_initComponents_8";
    static jpackage = "org.allbinary.graphics.j2me";
    static jinterfaces = " ChangeListener ";
    jouter = null;

    function initFields_MyFrame_MyFrame_Anon_initComponents_8() {
            ;
    }
        

        function jinit_MyFrame_MyFrame_Anon_initComponents_8_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_MyFrame_MyFrame_Anon_initComponents_8();
            this.jouter = jouter;
            return this;
        }
        

        function stateChanged_1(evt) {
            this.jouter.jTabbedPaneStateChanged_1(evt);
        }
}

::MyFrame_MyFrame_Anon_initComponents_9 <- class(::JObject) {
    static jclassname = "MyFrame_MyFrame_Anon_initComponents_9";
    static jpackage = "org.allbinary.graphics.j2me";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_MyFrame_MyFrame_Anon_initComponents_9() {
            ;
    }
        

        function jinit_MyFrame_MyFrame_Anon_initComponents_9_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_MyFrame_MyFrame_Anon_initComponents_9();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.fileJMenuActionPerformed_1(evt);
        }
}

::MyFrame_MyFrame_Anon_initComponents_10 <- class(::JObject) {
    static jclassname = "MyFrame_MyFrame_Anon_initComponents_10";
    static jpackage = "org.allbinary.graphics.j2me";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_MyFrame_MyFrame_Anon_initComponents_10() {
            ;
    }
        

        function jinit_MyFrame_MyFrame_Anon_initComponents_10_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_MyFrame_MyFrame_Anon_initComponents_10();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.newJMenuItemActionPerformed_1(evt);
        }
}

::MyFrame_MyFrame_Anon_initComponents_11 <- class(::JObject) {
    static jclassname = "MyFrame_MyFrame_Anon_initComponents_11";
    static jpackage = "org.allbinary.graphics.j2me";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_MyFrame_MyFrame_Anon_initComponents_11() {
            ;
    }
        

        function jinit_MyFrame_MyFrame_Anon_initComponents_11_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_MyFrame_MyFrame_Anon_initComponents_11();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.openJMenuItemActionPerformed_1(evt);
        }
}

::MyFrame_MyFrame_Anon_initComponents_12 <- class(::MouseAdapter) {
    static jclassname = "MyFrame_MyFrame_Anon_initComponents_12";
    static jpackage = "org.allbinary.graphics.j2me";
    static jinterfaces = " ";
    jouter = null;

    function initFields_MyFrame_MyFrame_Anon_initComponents_12() {
            ;
    }
        

        function jinit_MyFrame_MyFrame_Anon_initComponents_12_1(jouter) {
            ::MouseAdapter.jinit_MouseAdapter_0.call(this);
            this.initFields_MyFrame_MyFrame_Anon_initComponents_12();
            this.jouter = jouter;
            return this;
        }
        

        function mousePressed_1(evt) {
            this.jouter.saveJMenuItemMousePressed_1(evt);
        }
}

::MyFrame_MyFrame_Anon_initComponents_13 <- class(::JObject) {
    static jclassname = "MyFrame_MyFrame_Anon_initComponents_13";
    static jpackage = "org.allbinary.graphics.j2me";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_MyFrame_MyFrame_Anon_initComponents_13() {
            ;
    }
        

        function jinit_MyFrame_MyFrame_Anon_initComponents_13_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_MyFrame_MyFrame_Anon_initComponents_13();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.exportJMenuItem1ActionPerformed_1(evt);
        }
}

::MyFrame_MyFrame_Anon_initComponents_14 <- class(::JObject) {
    static jclassname = "MyFrame_MyFrame_Anon_initComponents_14";
    static jpackage = "org.allbinary.graphics.j2me";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_MyFrame_MyFrame_Anon_initComponents_14() {
            ;
    }
        

        function jinit_MyFrame_MyFrame_Anon_initComponents_14_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_MyFrame_MyFrame_Anon_initComponents_14();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.exitJMenuItemActionPerformed_1(evt);
        }
}

::MyFrame_MyFrame_Anon_initComponents_15 <- class(::MouseAdapter) {
    static jclassname = "MyFrame_MyFrame_Anon_initComponents_15";
    static jpackage = "org.allbinary.graphics.j2me";
    static jinterfaces = " ";
    jouter = null;

    function initFields_MyFrame_MyFrame_Anon_initComponents_15() {
            ;
    }
        

        function jinit_MyFrame_MyFrame_Anon_initComponents_15_1(jouter) {
            ::MouseAdapter.jinit_MouseAdapter_0.call(this);
            this.initFields_MyFrame_MyFrame_Anon_initComponents_15();
            this.jouter = jouter;
            return this;
        }
        

        function mousePressed_1(evt) {
            this.jouter.zoomInJMenuItemMousePressed_1(evt);
        }
}

::MyFrame_MyFrame_Anon_initComponents_16 <- class(::MouseAdapter) {
    static jclassname = "MyFrame_MyFrame_Anon_initComponents_16";
    static jpackage = "org.allbinary.graphics.j2me";
    static jinterfaces = " ";
    jouter = null;

    function initFields_MyFrame_MyFrame_Anon_initComponents_16() {
            ;
    }
        

        function jinit_MyFrame_MyFrame_Anon_initComponents_16_1(jouter) {
            ::MouseAdapter.jinit_MouseAdapter_0.call(this);
            this.initFields_MyFrame_MyFrame_Anon_initComponents_16();
            this.jouter = jouter;
            return this;
        }
        

        function mousePressed_1(evt) {
            this.jouter.zoomOutJMenuItemMousePressed_1(evt);
        }
}

::MyFrame_MyFrame_Anon_initComponents_17 <- class(::MouseAdapter) {
    static jclassname = "MyFrame_MyFrame_Anon_initComponents_17";
    static jpackage = "org.allbinary.graphics.j2me";
    static jinterfaces = " ";
    jouter = null;

    function initFields_MyFrame_MyFrame_Anon_initComponents_17() {
            ;
    }
        

        function jinit_MyFrame_MyFrame_Anon_initComponents_17_1(jouter) {
            ::MouseAdapter.jinit_MouseAdapter_0.call(this);
            this.initFields_MyFrame_MyFrame_Anon_initComponents_17();
            this.jouter = jouter;
            return this;
        }
        

        function mousePressed_1(evt) {
            this.jouter.explodeAllJMenuItemMousePressed_1(evt);
        }
}

::MyFrame_MyFrame_Anon_initComponents_18 <- class(::JObject) {
    static jclassname = "MyFrame_MyFrame_Anon_initComponents_18";
    static jpackage = "org.allbinary.graphics.j2me";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_MyFrame_MyFrame_Anon_initComponents_18() {
            ;
    }
        

        function jinit_MyFrame_MyFrame_Anon_initComponents_18_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_MyFrame_MyFrame_Anon_initComponents_18();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.frameJMenuActionPerformed_1(evt);
        }
}

::MyFrame_MyFrame_Anon_initComponents_19 <- class(::JObject) {
    static jclassname = "MyFrame_MyFrame_Anon_initComponents_19";
    static jpackage = "org.allbinary.graphics.j2me";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_MyFrame_MyFrame_Anon_initComponents_19() {
            ;
    }
        

        function jinit_MyFrame_MyFrame_Anon_initComponents_19_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_MyFrame_MyFrame_Anon_initComponents_19();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.centerJMenuItemActionPerformed_1(evt);
        }
}

::MyFrame_MyFrame_Anon_initComponents_20 <- class(::MouseAdapter) {
    static jclassname = "MyFrame_MyFrame_Anon_initComponents_20";
    static jpackage = "org.allbinary.graphics.j2me";
    static jinterfaces = " ";
    jouter = null;

    function initFields_MyFrame_MyFrame_Anon_initComponents_20() {
            ;
    }
        

        function jinit_MyFrame_MyFrame_Anon_initComponents_20_1(jouter) {
            ::MouseAdapter.jinit_MouseAdapter_0.call(this);
            this.initFields_MyFrame_MyFrame_Anon_initComponents_20();
            this.jouter = jouter;
            return this;
        }
        

        function mousePressed_1(evt) {
            this.jouter.autoExplodeJMenuItemMousePressed_1(evt);
        }
}

::MyFrame_MyFrame_Anon_initComponents_21 <- class(::JObject) {
    static jclassname = "MyFrame_MyFrame_Anon_initComponents_21";
    static jpackage = "org.allbinary.graphics.j2me";
    static jinterfaces = " ActionListener ";
    jouter = null;

    function initFields_MyFrame_MyFrame_Anon_initComponents_21() {
            ;
    }
        

        function jinit_MyFrame_MyFrame_Anon_initComponents_21_1(jouter) {
            ::JObject.jinit_JObject_0.call(this);
            this.initFields_MyFrame_MyFrame_Anon_initComponents_21();
            this.jouter = jouter;
            return this;
        }
        

        function actionPerformed_1(evt) {
            this.jouter.jMenuItem1ActionPerformed_1(evt);
        }
}

::MyFrame_MyFrame_Anon_initComponents_22 <- class(::MouseAdapter) {
    static jclassname = "MyFrame_MyFrame_Anon_initComponents_22";
    static jpackage = "org.allbinary.graphics.j2me";
    static jinterfaces = " ";
    jouter = null;

    function initFields_MyFrame_MyFrame_Anon_initComponents_22() {
            ;
    }
        

        function jinit_MyFrame_MyFrame_Anon_initComponents_22_1(jouter) {
            ::MouseAdapter.jinit_MouseAdapter_0.call(this);
            this.initFields_MyFrame_MyFrame_Anon_initComponents_22();
            this.jouter = jouter;
            return this;
        }
        

        function mousePressed_1(evt) {
            this.jouter.autoRotateGenerationJMenuItemMousePressed_1(evt);
        }
}


