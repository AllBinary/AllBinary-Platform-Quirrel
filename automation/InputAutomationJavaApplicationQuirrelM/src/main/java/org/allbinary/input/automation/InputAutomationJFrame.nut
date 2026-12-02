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
// package org.allbinary.input.automation

::InputAutomationJFrame <- class(::JFrame) {
    static jclassname = "InputAutomationJFrame";
    static jpackage = "org.allbinary.input.automation";
    static jinterfaces = " InputAutomationConfigurationModuleChangeListener InputAutomationRobotChangeListener HelpSetListener ";
    logUtil = null;
    commonStrings = null;
    inputAutomationModuleConfigurations = null;
    inputAutomationModuleFactory = null;
    inputAutomationModuleInterface = null;
    runnableInterface = null;
    thread = null;
    helpSet = null;
    uri = null;
    aboutJMenuItem = null;
    automationModuleConfigurationJPanel = null;
    gameRobotJTabbedPane = null;
    helpJMenuItem = null;
    inputAutomationModuleJList = null;
    inputAutomationModuleJPanel = null;
    jScrollPane1 = null;
    mainJMenuBar = null;
    modulesJMenuItem = null;
    noModuleSelectedJDialog = null;
    noModuleSelectedJLabel = null;
    optionsJMenu = null;
    processingJMenu = null;
    startJMenuItem = null;
    stopJMenuItem = null;
    stopOnFocusJCheckBoxMenuItem = null;
    subscriptionJMenuItem = null;
    toolsJMenu = null;
    updatesJMenuItem = null;

    function initFields_InputAutomationJFrame() {
        this.logUtil = ::LogUtil.getInstance_0();
        this.commonStrings = ::CommonStrings.getInstance_0();
        this.inputAutomationModuleConfigurations = ::InputAutomationModuleConfigurations().jinit_InputAutomationModuleConfigurations_0();
        this.inputAutomationModuleFactory = null;
        this.inputAutomationModuleInterface = null;
        this.runnableInterface = null;
        this.thread = null;
        ;
        this.uri = ::URI().jinit_URI_1("http://geocities.com/allbinary/");
        this.aboutJMenuItem = null;
        this.automationModuleConfigurationJPanel = null;
        this.gameRobotJTabbedPane = null;
        this.helpJMenuItem = null;
        this.inputAutomationModuleJList = null;
        this.inputAutomationModuleJPanel = null;
        this.jScrollPane1 = null;
        this.mainJMenuBar = null;
        this.modulesJMenuItem = null;
        this.noModuleSelectedJDialog = null;
        this.noModuleSelectedJLabel = null;
        this.optionsJMenu = null;
        this.processingJMenu = null;
        this.startJMenuItem = null;
        this.stopJMenuItem = null;
        this.stopOnFocusJCheckBoxMenuItem = null;
        this.subscriptionJMenuItem = null;
        this.toolsJMenu = null;
        this.updatesJMenuItem = null;
    }
    function staticGet_INPUTAUTOMATION_JFRAME() {
        if (!("InputAutomationJFrame.INPUTAUTOMATION_JFRAME" in ::jstatic)) {
            ::jstatic["InputAutomationJFrame.INPUTAUTOMATION_JFRAME"] <- null;
            ::jstatic["InputAutomationJFrame.INPUTAUTOMATION_JFRAME"] <- null;
        }
        return ::jstatic["InputAutomationJFrame.INPUTAUTOMATION_JFRAME"];
    }
    function staticSet_INPUTAUTOMATION_JFRAME(value) {
        ::jstatic["InputAutomationJFrame.INPUTAUTOMATION_JFRAME"] <- value;
        return value;
    };
    

    function jinit_InputAutomationJFrame_0() {
        ::JFrame.jinit_JFrame_0.call(this);
        this.initFields_InputAutomationJFrame();
        this.initComponents_0();
        local url = ::jgetclass(this).getResource_1("/help/Help.hs");
        this.logUtil.putF_3(("URL: " + ::jstr(url)), this, this.commonStrings.CONSTRUCTOR);
        this.helpSet = ::JavaHelpUtil.getInstance_0().getHelpSet_1(url);
        url = ::jgetclass(this).getResource_1("/resources/allbinaryicon8bit.jpg");
        local imageIcon = ::ImageIcon().jinit_ImageIcon_1(url);
        this.setIconImage_1(imageIcon.getImage_0());
        this.init_0();
        return this;
    }
    

    function helpSetAdded_1(helpSetEvent) {
        this.helpSet.add_1(helpSetEvent.getHelpSet_0());
    }
    

    function helpSetRemoved_1(helpSetEvent) {
        this.helpSet.remove_1(helpSetEvent.getHelpSet_0());
    }
    

    function init_0() {
        local inputAutomationConfigurationFactory = ::InputAutomationConfigurationFactory.getInstance_0();
        inputAutomationConfigurationFactory.init_1(::InputAutomationClientInformationFactory.getInstance_0());
        local inputAutomationModuleConfigurationList = inputAutomationConfigurationFactory.inputAutomationConfiguration.getInputAutomationModuleConfigurationList_0();
        if ((inputAutomationModuleConfigurationList == null)) {
        } else {
            this.inputAutomationModuleConfigurations = ::InputAutomationModuleConfigurations().jinit_InputAutomationModuleConfigurations_1(inputAutomationModuleConfigurationList);
        }
        this.inputAutomationModuleFactory = ::InputAutomationModuleFactoryFactory().jinit_InputAutomationModuleFactoryFactory_2(this.inputAutomationModuleConfigurations, this);
        (::JListSwingWorker().jinit_JListSwingWorker_2(this.inputAutomationModuleJList, this.inputAutomationModuleFactory.getListModel_0())).execute_0();
        this.gameRobotJTabbedPane.setEnabledAt_2(1, false);
        this.gameRobotJTabbedPane.setSelectedIndex_1(0);
    }
    

    function initComponents_0() {
        this.noModuleSelectedJDialog = ::JDialog().jinit_JDialog_0();
        this.noModuleSelectedJLabel = ::JLabel().jinit_JLabel_0();
        this.gameRobotJTabbedPane = ::JTabbedPane().jinit_JTabbedPane_0();
        this.inputAutomationModuleJPanel = ::JPanel().jinit_JPanel_0();
        this.jScrollPane1 = ::JScrollPane().jinit_JScrollPane_0();
        this.inputAutomationModuleJList = ::JList().jinit_JList_0();
        this.automationModuleConfigurationJPanel = ::JPanel().jinit_JPanel_0();
        this.mainJMenuBar = ::JMenuBar().jinit_JMenuBar_0();
        this.processingJMenu = ::JMenu().jinit_JMenu_0();
        this.startJMenuItem = ::JMenuItem().jinit_JMenuItem_0();
        this.stopJMenuItem = ::JMenuItem().jinit_JMenuItem_0();
        this.optionsJMenu = ::JMenu().jinit_JMenu_0();
        this.stopOnFocusJCheckBoxMenuItem = ::JCheckBoxMenuItem().jinit_JCheckBoxMenuItem_0();
        this.toolsJMenu = ::JMenu().jinit_JMenu_0();
        this.helpJMenuItem = ::JMenuItem().jinit_JMenuItem_0();
        this.updatesJMenuItem = ::JMenuItem().jinit_JMenuItem_0();
        this.subscriptionJMenuItem = ::JMenuItem().jinit_JMenuItem_0();
        this.modulesJMenuItem = ::JMenuItem().jinit_JMenuItem_0();
        this.aboutJMenuItem = ::JMenuItem().jinit_JMenuItem_0();
        this.noModuleSelectedJDialog.setMinimumSize_1(::Dimension().jinit_Dimension_2(200, 100));
        this.noModuleSelectedJLabel.setText_1("Please Select A Module");
        local noModuleSelectedJDialogLayout = ::GroupLayout().jinit_GroupLayout_1(this.noModuleSelectedJDialog.getContentPane_0());
        this.noModuleSelectedJDialog.getContentPane_0().setLayout_1(noModuleSelectedJDialogLayout);
        noModuleSelectedJDialogLayout.setHorizontalGroup_1(noModuleSelectedJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(noModuleSelectedJDialogLayout.createSequentialGroup_0().addContainerGap_0().addComponent_1(this.noModuleSelectedJLabel).addContainerGap_2(::GroupLayout.staticGet_DEFAULT_SIZE(), ::Short.staticGet_MAX_VALUE())));
        noModuleSelectedJDialogLayout.setVerticalGroup_1(noModuleSelectedJDialogLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addComponent_5(this.noModuleSelectedJLabel, ::GroupLayout.staticGet_Alignment().TRAILING, ::GroupLayout.staticGet_DEFAULT_SIZE(), 48, ::Short.staticGet_MAX_VALUE()));
        this.setDefaultCloseOperation_1(::WindowConstants.staticGet_EXIT_ON_CLOSE());
        this.setMinimumSize_1(::Dimension().jinit_Dimension_2(325, 215));
        this.setResizable_1(false);
        this.addWindowFocusListener_1((class(::WindowFocusListener) {
            

            function windowGainedFocus_1(evt) {
                this.formWindowGainedFocus_1(evt);
            }
            

            function windowLostFocus_1(evt) {
                this.formWindowLostFocus_1(evt);
            }
        })().jinit_WindowFocusListener_0());
        this.addFocusListener_1((class(::FocusAdapter) {
            

            function focusGained_1(evt) {
                this.formFocusGained_1(evt);
            }
            

            function focusLost_1(evt) {
                this.formFocusLost_1(evt);
            }
        })().jinit_FocusAdapter_0());
        this.gameRobotJTabbedPane.setMinimumSize_1(::Dimension().jinit_Dimension_2(320, 200));
        this.inputAutomationModuleJList.setMinimumSize_1(::Dimension().jinit_Dimension_2(200, 0));
        this.inputAutomationModuleJList.addListSelectionListener_1((class(::ListSelectionListener) {
            

            function valueChanged_1(evt) {
                this.inputAutomationModuleJListValueChanged_1(evt);
            }
        })().jinit_ListSelectionListener_0());
        this.jScrollPane1.setViewportView_1(this.inputAutomationModuleJList);
        local inputAutomationModuleJPanelLayout = ::GroupLayout().jinit_GroupLayout_1(this.inputAutomationModuleJPanel);
        this.inputAutomationModuleJPanel.setLayout_1(inputAutomationModuleJPanelLayout);
        inputAutomationModuleJPanelLayout.setHorizontalGroup_1(inputAutomationModuleJPanelLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(inputAutomationModuleJPanelLayout.createSequentialGroup_0().addComponent_4(this.jScrollPane1, ::GroupLayout.staticGet_PREFERRED_SIZE(), 199, ::GroupLayout.staticGet_PREFERRED_SIZE()).addContainerGap_2(367, ::Short.staticGet_MAX_VALUE())));
        inputAutomationModuleJPanelLayout.setVerticalGroup_1(inputAutomationModuleJPanelLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGroup_1(inputAutomationModuleJPanelLayout.createSequentialGroup_0().addComponent_4(this.jScrollPane1, ::GroupLayout.staticGet_PREFERRED_SIZE(), 330, ::GroupLayout.staticGet_PREFERRED_SIZE()).addContainerGap_2(::GroupLayout.staticGet_DEFAULT_SIZE(), ::Short.staticGet_MAX_VALUE())));
        this.gameRobotJTabbedPane.addTab_2("Modules", this.inputAutomationModuleJPanel);
        local automationModuleConfigurationJPanelLayout = ::GroupLayout().jinit_GroupLayout_1(this.automationModuleConfigurationJPanel);
        this.automationModuleConfigurationJPanel.setLayout_1(automationModuleConfigurationJPanelLayout);
        automationModuleConfigurationJPanelLayout.setHorizontalGroup_1(automationModuleConfigurationJPanelLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGap_3(0, 566, ::Short.staticGet_MAX_VALUE()));
        automationModuleConfigurationJPanelLayout.setVerticalGroup_1(automationModuleConfigurationJPanelLayout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGap_3(0, 334, ::Short.staticGet_MAX_VALUE()));
        this.gameRobotJTabbedPane.addTab_2("Configuration", this.automationModuleConfigurationJPanel);
        this.processingJMenu.setText_1("Processing");
        this.processingJMenu.setToolTipText_1("Set module processing state");
        this.startJMenuItem.setText_1(this.commonStrings.START);
        this.startJMenuItem.addActionListener_1((class(::ActionListener) {
            

            function actionPerformed_1(evt) {
                this.startJMenuItemActionPerformed_1(evt);
            }
        })().jinit_ActionListener_0());
        this.processingJMenu.add_1(this.startJMenuItem);
        this.stopJMenuItem.setText_1("Stop");
        this.stopJMenuItem.addActionListener_1((class(::ActionListener) {
            

            function actionPerformed_1(evt) {
                this.stopJMenuItemActionPerformed_1(evt);
            }
        })().jinit_ActionListener_0());
        this.processingJMenu.add_1(this.stopJMenuItem);
        this.mainJMenuBar.add_1(this.processingJMenu);
        this.optionsJMenu.setText_1("Options");
        this.optionsJMenu.addActionListener_1((class(::ActionListener) {
            

            function actionPerformed_1(evt) {
                this.optionsJMenuActionPerformed_1(evt);
            }
        })().jinit_ActionListener_0());
        this.stopOnFocusJCheckBoxMenuItem.setSelected_1(true);
        this.stopOnFocusJCheckBoxMenuItem.setEnabled_1(false);
        this.stopOnFocusJCheckBoxMenuItem.setLabel_1("Stop Module On Focus");
        this.stopOnFocusJCheckBoxMenuItem.addActionListener_1((class(::ActionListener) {
            

            function actionPerformed_1(evt) {
                this.stopOnFocusJCheckBoxMenuItemActionPerformed_1(evt);
            }
        })().jinit_ActionListener_0());
        this.optionsJMenu.add_1(this.stopOnFocusJCheckBoxMenuItem);
        this.mainJMenuBar.add_1(this.optionsJMenu);
        this.toolsJMenu.setText_1("Help");
        this.helpJMenuItem.setText_1("Help");
        this.helpJMenuItem.addActionListener_1((class(::ActionListener) {
            

            function actionPerformed_1(evt) {
                this.helpJMenuItemActionPerformed_1(evt);
            }
        })().jinit_ActionListener_0());
        this.toolsJMenu.add_1(this.helpJMenuItem);
        this.updatesJMenuItem.setText_1("Updates");
        this.updatesJMenuItem.addActionListener_1((class(::ActionListener) {
            

            function actionPerformed_1(evt) {
                this.updatesJMenuItemActionPerformed_1(evt);
            }
        })().jinit_ActionListener_0());
        this.toolsJMenu.add_1(this.updatesJMenuItem);
        this.subscriptionJMenuItem.setText_1("Subscription");
        this.subscriptionJMenuItem.addActionListener_1((class(::ActionListener) {
            

            function actionPerformed_1(evt) {
                this.subscriptionJMenuItemActionPerformed_1(evt);
            }
        })().jinit_ActionListener_0());
        this.toolsJMenu.add_1(this.subscriptionJMenuItem);
        this.modulesJMenuItem.setText_1("Module Manager");
        this.modulesJMenuItem.addActionListener_1((class(::ActionListener) {
            

            function actionPerformed_1(evt) {
                this.modulesJMenuItemActionPerformed_1(evt);
            }
        })().jinit_ActionListener_0());
        this.toolsJMenu.add_1(this.modulesJMenuItem);
        this.aboutJMenuItem.setText_1("About");
        this.aboutJMenuItem.addActionListener_1((class(::ActionListener) {
            

            function actionPerformed_1(evt) {
                this.aboutJMenuItemActionPerformed_1(evt);
            }
        })().jinit_ActionListener_0());
        this.toolsJMenu.add_1(this.aboutJMenuItem);
        this.mainJMenuBar.add_1(this.toolsJMenu);
        this.setJMenuBar_1(this.mainJMenuBar);
        local layout = ::GroupLayout().jinit_GroupLayout_1(this.getContentPane_0());
        this.getContentPane_0().setLayout_1(layout);
        layout.setHorizontalGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addComponent_5(this.gameRobotJTabbedPane, ::GroupLayout.staticGet_Alignment().TRAILING, ::GroupLayout.staticGet_DEFAULT_SIZE(), 571, ::Short.staticGet_MAX_VALUE()));
        layout.setVerticalGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addComponent_5(this.gameRobotJTabbedPane, ::GroupLayout.staticGet_Alignment().TRAILING, ::GroupLayout.staticGet_DEFAULT_SIZE(), 359, ::Short.staticGet_MAX_VALUE()));
        this.pack_0();
    }
    

    function subscriptionJMenuItemActionPerformed_1(evt) {
        try {
            ::Desktop.getDesktop_0().browse_1(this.uri);
        } catch (jcaught0v) {
            local jcaught0 = ::jcatch(jcaught0v);
            if (::jinstanceof(jcaught0, "Exception")) {
                local e = jcaught0;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "subscriptionJMenuItemActionPerformed", e);
            } else {
                throw jcaught0;
            }
        }
    }
    

    function updatesJMenuItemActionPerformed_1(evt) {
        try {
            ::Desktop.getDesktop_0().browse_1(this.uri);
        } catch (jcaught1v) {
            local jcaught1 = ::jcatch(jcaught1v);
            if (::jinstanceof(jcaught1, "Exception")) {
                local e = jcaught1;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "updatesJMenuItemActionPerformed", e);
            } else {
                throw jcaught1;
            }
        }
    }
    

    function aboutJMenuItemActionPerformed_1(evt) {
        local textJDialog = ::BasicTextJDialog().jinit_BasicTextJDialog_1("Copyright (c) 2002-2007 AllBinary");
        textJDialog.setVisible_1(true);
        textJDialog.setLocationRelativeTo_1(this);
    }
    

    function modulesJMenuItemActionPerformed_1(evt) {
        try {
            ::DesktopBundle().jinit_DesktopBundle_0().start_0();
        } catch (jcaught2v) {
            local jcaught2 = ::jcatch(jcaught2v);
            if (::jinstanceof(jcaught2, "Exception")) {
                local e = jcaught2;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "modulesJMenuItemActionPerformed", e);
            } else {
                throw jcaught2;
            }
        }
    }
    

    function helpJMenuItemActionPerformed_1(evt) {
        ::JavaHelpUtil.getInstance_0().show_1(this.helpSet);
    }
    

    function stopOnFocusJCheckBoxMenuItemActionPerformed_1(evt) {
    }
    

    function optionsJMenuActionPerformed_1(evt) {
    }
    

    function formWindowLostFocus_1(evt) {
        this.logUtil.putF_3("Nothing", this, "focusLost");
    }
    

    function formWindowGainedFocus_1(evt) {
        if (this.stopOnFocusJCheckBoxMenuItem.isSelected_0()) {
            this.logUtil.putF_3("Stopping", this, "focusGained");
            if ((this.runnableInterface != null)) {
                this.runnableInterface.setRunning_1(false);
            }
        }
    }
    

    function formFocusLost_1(evt) {
    }
    

    function formFocusGained_1(evt) {
    }
    

    function inputAutomationModuleJListValueChanged_1(evt) {
        try {
            local gameAutomationRobotModuleNameString = this.inputAutomationModuleJList.getSelectedValue_0();
            if ((gameAutomationRobotModuleNameString != null)) {
                this.inputAutomationModuleInterface = this.inputAutomationModuleFactory.getInstance_1(gameAutomationRobotModuleNameString);
                this.getAutomationModuleConfigurationJPanel_0().removeAll_0();
                local layout = this.getAutomationModuleConfigurationJPanel_0().getLayout_0();
                layout.setHorizontalGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGap_3(0, 395, ::Short.staticGet_MAX_VALUE()).addComponent_4(this.inputAutomationModuleInterface.getConfigurationJPanel_0(), ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE()));
                layout.setVerticalGroup_1(layout.createParallelGroup_1(::GroupLayout.staticGet_Alignment().LEADING).addGap_3(0, 256, ::Short.staticGet_MAX_VALUE()).addComponent_4(this.inputAutomationModuleInterface.getConfigurationJPanel_0(), ::GroupLayout.staticGet_PREFERRED_SIZE(), ::GroupLayout.staticGet_DEFAULT_SIZE(), ::GroupLayout.staticGet_PREFERRED_SIZE()));
                this.gameRobotJTabbedPane.setEnabledAt_2(1, true);
                this.logUtil.putF_3((("Setting Module: " + gameAutomationRobotModuleNameString) + " and Configuration JPanel"), this, "gameAutomationRobotModuleJListValueChanged");
            } else {
                this.logUtil.putF_3("Module name was null", this, "gameAutomationRobotModuleJListValueChanged");
                this.gameRobotJTabbedPane.setEnabledAt_2(1, false);
            }
        } catch (jcaught3v) {
            local jcaught3 = ::jcatch(jcaught3v);
            if (::jinstanceof(jcaught3, "Exception")) {
                local e = jcaught3;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "gameAutomationRobotModuleJListValueChanged", e);
            } else {
                throw jcaught3;
            }
        }
    }
    

    function stopJMenuItemActionPerformed_1(evt) {
        if ((this.runnableInterface != null)) {
            this.runnableInterface.setRunning_1(false);
        } else {
            this.noModuleSelectedJDialog.setVisible_1(true);
            this.noModuleSelectedJDialog.setLocationRelativeTo_1(this);
        }
    }
    

    function startJMenuItemActionPerformed_1(evt) {
        try {
            this.logUtil.putF_3("Starting", this, "startJMenuItemActionPerformed");
            if ((this.inputAutomationModuleInterface != null)) {
                this.runnableInterface = this.inputAutomationModuleInterface.getInstance_0();
                if ((this.runnableInterface != null)) {
                    this.thread = ::Thread().jinit_Thread_1(this.runnableInterface);
                    this.thread.setPriority_1(::jint(::Thread.staticGet_MIN_PRIORITY() + 1));
                    this.thread.start_0();
                } else {
                    this.logUtil.putF_3("Runnnable was null", this, "startJMenuItemActionPerformed");
                    this.noModuleSelectedJDialog.setVisible_1(true);
                    this.noModuleSelectedJDialog.setLocationRelativeTo_1(this);
                }
            } else {
                this.logUtil.putF_3("InputAutomationModuleInterface was null", this, "startJMenuItemActionPerformed");
                this.noModuleSelectedJDialog.setVisible_1(true);
                this.noModuleSelectedJDialog.setLocationRelativeTo_1(this);
            }
        } catch (jcaught4v) {
            local jcaught4 = ::jcatch(jcaught4v);
            if (::jinstanceof(jcaught4, "Exception")) {
                local e = jcaught4;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "startJMenuItemActionPerformed", e);
            } else {
                throw jcaught4;
            }
        }
    }
    

    function getInstance_0() {
        return ::InputAutomationJFrame.staticGet_INPUTAUTOMATION_JFRAME();
    }
    

    function destroy_0() {
        ::InputAutomationJFrame.staticGet_INPUTAUTOMATION_JFRAME().setVisible_1(false);
    }
    

    function create_1(inputAutomationBundleActivatorListenerInterface) {
        ::LogConfigTypeFactory.getInstance_0();
        local appUrlGlobals = ::AppUrlGlobals().jinit_AppUrlGlobals_0();
        appUrlGlobals.setWebappPath_1("G:/mnt/bc/mydev/work_automation/automation/run/");
        ::URLGLOBALS.init_1(appUrlGlobals);
        ::WebappClassLoaderInfo.setLoader_1(::jgetclass(appUrlGlobals).getClassLoader_0());
        ::EventQueue.invokeLater_1((class(::ARunnable) {
            

            function run_0() {
                local logUtil = ::LogUtil.getInstance_0();
                local commonStrings = ::CommonStrings.getInstance_0();
                try {
                    logUtil.putF_3("Running", this, commonStrings.RUN);
                    ::InputAutomationJFrame.staticSet_INPUTAUTOMATION_JFRAME(::InputAutomationJFrame().jinit_InputAutomationJFrame_0());
                    ::InputRobotFactory.getInstance_0().addListener_1(::InputAutomationJFrame.getInstance_0());
                    if ((inputAutomationBundleActivatorListenerInterface != null)) {
                        inputAutomationBundleActivatorListenerInterface.registerAsService_0();
                        inputAutomationBundleActivatorListenerInterface.useServices_0();
                    }
                    ::InputAutomationJFrame.staticGet_INPUTAUTOMATION_JFRAME().setVisible_1(true);
                } catch (jcaught5v) {
                    local jcaught5 = ::jcatch(jcaught5v);
                    if (::jinstanceof(jcaught5, "Exception")) {
                        local e = jcaught5;
                    logUtil.put_4(commonStrings.EXCEPTION, this, commonStrings.RUN, e);
                    } else {
                        throw jcaught5;
                    }
                }
            }
        })().jinit_ARunnable_0());
    }
    

    function main_1(args) {
        ::InputAutomationJFrame.create_1(null);
    }
    

    function getAutomationModuleConfigurationJPanel_0() {
        return this.automationModuleConfigurationJPanel;
    }
    

    function setAutomationModuleConfigurationJPanel_1(automationModuleConfigurationJPanel) {
        this.automationModuleConfigurationJPanel = automationModuleConfigurationJPanel;
    }
    

    // jquirrel overload: InputAutomationRobotChangeEvent
    function onAdd_1_jo1(inputAutomationRobotChangeEvent) {
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, "onAdd");
            ::InputRobotFactory.getInstance_0().add_1(inputAutomationRobotChangeEvent.getInputAutomationRobotInterfaceWrapper_0().getInputRobotInterface_0());
        } catch (jcaught6v) {
            local jcaught6 = ::jcatch(jcaught6v);
            if (::jinstanceof(jcaught6, "Exception")) {
                local e = jcaught6;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "onAdd", e);
            } else {
                throw jcaught6;
            }
        }
    }
    

    // jquirrel overload: InputAutomationRobotChangeEvent
    function onRemove_1_jo1(inputAutomationRobotChangeEvent) {
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, "onRemove");
            ::InputRobotFactory.getInstance_0().add_1(inputAutomationRobotChangeEvent.getInputAutomationRobotInterfaceWrapper_0().getInputRobotInterface_0());
        } catch (jcaught7v) {
            local jcaught7 = ::jcatch(jcaught7v);
            if (::jinstanceof(jcaught7, "Exception")) {
                local e = jcaught7;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "onRemove", e);
            } else {
                throw jcaught7;
            }
        }
    }
    

    // jquirrel overload: InputAutomationConfigurationModuleChangeEvent
    function onAdd_1_jo2(inputAutomationConfigurationChangeEvent) {
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, "onAdd");
            this.inputAutomationModuleConfigurations.add_1(inputAutomationConfigurationChangeEvent.getInputAutomationModuleConfiguration_0());
            this.init_0();
        } catch (jcaught8v) {
            local jcaught8 = ::jcatch(jcaught8v);
            if (::jinstanceof(jcaught8, "Exception")) {
                local e = jcaught8;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "onAdd", e);
            } else {
                throw jcaught8;
            }
        }
    }

    // Quirrel: Java overloads of onAdd_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function onAdd_1(jarg0) {
        if (::jquirreloverload([jarg0], "InputAutomationRobotChangeEvent")) return this.onAdd_1_jo1(jarg0);
        return this.onAdd_1_jo2(jarg0);
    }
    

    // jquirrel overload: InputAutomationConfigurationModuleChangeEvent
    function onRemove_1_jo2(inputAutomationConfigurationChangeEvent) {
        try {
            this.logUtil.putF_3(this.commonStrings.START, this, "onRemove");
            local inputAutomationConfiguration = ::InputAutomationConfigurationFactory.getInstance_0().inputAutomationConfiguration;
            local inputAutomationModuleConfigurationList = inputAutomationConfiguration.getInputAutomationModuleConfigurationList_0();
            if ((inputAutomationModuleConfigurationList == null)) {
                local logUtil = ::LogUtil.getInstance_0();
                local commonStrings = ::CommonStrings.getInstance_0();
                logUtil.putF_3(("inputAutomationModuleConfigurationList: " + ::jstr(inputAutomationModuleConfigurationList)), this, commonStrings.INIT);
                throw ::Exception().jinit_Exception_0();
            }
            local inputAutomationModuleConfigurations = ::InputAutomationModuleConfigurations().jinit_InputAutomationModuleConfigurations_1(inputAutomationConfiguration.getInputAutomationModuleConfigurationList_0());
            inputAutomationModuleConfigurations.remove_1(inputAutomationConfigurationChangeEvent.getInputAutomationModuleConfiguration_0());
            this.init_0();
        } catch (jcaught9v) {
            local jcaught9 = ::jcatch(jcaught9v);
            if (::jinstanceof(jcaught9, "Exception")) {
                local e = jcaught9;
            this.logUtil.put_4(this.commonStrings.EXCEPTION, this, "onRemove", e);
            } else {
                throw jcaught9;
            }
        }
    }

    // Quirrel: Java overloads of onRemove_1 with the same arity, chosen by the argument kinds (Quirrel has one class member per name)
    function onRemove_1(jarg0) {
        if (::jquirreloverload([jarg0], "InputAutomationRobotChangeEvent")) return this.onRemove_1_jo1(jarg0);
        return this.onRemove_1_jo2(jarg0);
    }
}


