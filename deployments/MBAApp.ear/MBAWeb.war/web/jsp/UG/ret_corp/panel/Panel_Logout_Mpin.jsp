<%@ include file="CommonInclude.jsp"%><Viewcontainer id="Panel_LoginRq"
	pagetype="New" styleclass="clsFMBViewcontainer">
<Panel id="master_panel" styleclass="clsFMBmasterpanelstyle">
<Panel id="header_panel" styleclass="clsFMBHeaderPanel">
<Panel id="central_menu_panel" styleclass="clsFMBCentralMenuButtonPanel">
           <Button id="central_menu_button" type="button" bgimagesrc="ic_menu.png"  styleclass="clsFMBButtonLogout"  value="menu" anchor="Panel_Central_NonLoginMenu&amp;AUTHENTICATION_REQUEST=True&amp;__AUTHENTICATE__=1"></Button>
         </Panel>
<Panel id ="logo_panel" styleclass="clsFMBLogoPanel">
<Image id="logo" imagesrc="logo.png" styleclass="clsFMBLogo" umeenabled="true"></Image>
</Panel>
</Panel>
<Panel id="moduleheaderpanel" styleclass="clsFMBModuleHeaderPanel">
<Panel id="module_panel" styleclass="clsFMBModulecontentpnl">
<Label id="module_label" styleclass="clsFMBModuleLabel"><mba:message
	key="Panel.Label.Welcomelabel" /></Label>
</Panel>
<Panel id="module_help_panel" styleclass="clsFMBHelpPanel">
<Button anchor="ContextHelp&amp;helpPage=Panel_LoginRq"
	bgimagesrc="ic_help.png" id="help" name="help"
	styleclass="clsFMBHelpbutton" type="button"></Button>
</Panel>
</Panel>
<Panel id="bodypanel" styleclass="clsFMBBodyPanel">
<Panel id="Username_panel" styleclass="clsFMBRowStyle"
	widget-id="PUsername_prathamesh_r">
<Panel id="panel1" styleclass="clsFMBElementStyle1">
<Label id="usernamelabel" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.Username" /></Label>
</Panel>
<Panel id="panel2" styleclass="clsFMBElementStyle2">
<Input id="CorpId" name="CorpId" styleclass="clsFMBTextbox" type="text"></Input>
</Panel>
</Panel>
<Panel id="password_pa" styleclass="clsFMBRowStyle"
	widget-id="PPassword_prathamesh_r">
<Panel id="panel3" styleclass="clsFMBElementStyle1">
<Label id="Password" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.MPin" /></Label>
</Panel>
<Panel id="panel4" styleclass="clsFMBElementStyle2">
<Input id="OTP" name="OTP" styleclass="clsFMBPasswordTextbox"
	type="password"></Input>
</Panel>
</Panel>
<Panel id="panel_twobutton" styleclass="clsFMBFormTwoButton"
	widget-id="FMBFormTwoButton_sivanagaraju_k">
<Input checked="0" id="remember_username" name="remember_username"
	styleclass="clsFMBCheckbox" type="checkbox"
	value="Remember Username"></Input>
	<Label id="Password" styleclass="clsFMBLabelRememberpswrd"><mba:message
	key="Panel.Label.Rememberusername" /></Label>
<Button id="__AUTHENTICATE__" name="__AUTHENTICATE__"
	styleclass="clsFMBGoButton" type="submit"><mba:message
	key="Panel.Button.Go" /></Button>
</Panel>
<Line id="line1" styleclass="clsFMBLineStyle_login"></Line>
<Panel id="forgot_mpin_panel" styleclass="clsFMBButtonSmallPanel">
<Label id="forgot_mpin_label" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.ForgotMpinlabel" /></Label>
<Panel id="arrow1" styleclass="clsFMBRightArrowPanel">
<Image id="header_image1" imagesrc="ic_right_arrow.png"
	styleclass="clsFMBRightArrowImage" umeenabled="true"></Image>
</Panel>
<Events>
<Event action="anchor" pageid="Panel_ForgotMPIN" type="click"></Event>
</Events>
</Panel>
<Line id="line2" styleclass="clsFMBLineStyle_login"></Line>
<Panel id="forgot_password_panel" styleclass="clsFMBButtonSmallPanel">
<Label id="forgot_password_label" styleclass="clsFMBLabel"><mba:message
	key="Panel.Button.ftp" /></Label>
<Panel id="arrow2" styleclass="clsFMBRightArrowPanel">
<Image id="header_image2" imagesrc="ic_right_arrow.png"
	styleclass="clsFMBRightArrowImage" umeenabled="true"></Image>
</Panel>
<Events>
<Event action="anchor" pageid="Panel_ForgotPassword" type="click"></Event>
</Events>
</Panel>
<Line id="line3" styleclass="clsFMBLineStyle_login"></Line>
<Panel id="actiavte_panel" styleclass="clsFMBButtonSmallPanel">
<Label id="actiavte_label" styleclass="clsFMBLabel"><mba:message
	key="Panel.Button.Activate" /></Label>
<Panel id="arrow3" styleclass="clsFMBRightArrowPanel">
<Image id="header_image3" imagesrc="ic_right_arrow.png"
	styleclass="clsFMBRightArrowImage" umeenabled="true"></Image>
</Panel>
<Events>
<Event action="anchor" pageid="Panel_Activation_UserAndPassowrdRq"
	type="click"></Event>
</Events>
</Panel>
<Line id="line4" styleclass="clsFMBLineStyle_login"></Line>
<Panel id="inquire_status_panel" styleclass="clsFMBButtonSmallPanel">
<Label id="inquire_status_label" styleclass="clsFMBLabel"><mba:message
	key="Panel.Label.InquireRegstatus" /></Label>
<Panel id="arrow4" styleclass="clsFMBRightArrowPanel">
<Image id="header_image4" imagesrc="ic_right_arrow.png"
	styleclass="clsFMBRightArrowImage" umeenabled="true"></Image>
</Panel>
<Events>
<Event action="anchor" pageid="" type="click"></Event>
</Events>
</Panel>
<Line id="line5" styleclass="clsFMBLineStyle_login"></Line>
<Panel id="button_panel" styleclass="clsFMBFormTwoButton"
	widget-id="FMBFormTwoButton_sivanagaraju_k">
<Button id="register" name="register" styleclass="clsFMBRegisterButton"
	type="button"></Button>
</Panel>
<Line id="line6" styleclass="clsFMBLineStyle_login"></Line>
</Panel>
<Panel id="hiddeninputs" styleclass="abc">
<Input hidden="1" id="MBLocale" name="MBLocale" styleclass="abc"
	type="text" value="en"></Input>
<Input hidden="1" id="AUTHENTICATION_REQUEST"
	name="AUTHENTICATION_REQUEST" styleclass="abc" type="text" value="True">
True
</Input>
<Input hidden="1" id="__AUTHENTICATE" name="__AUTHENTICATE__"
	styleclass="abc" type="text" value="1">
1
</Input>
<Input hidden="1" id="Language" name="Language" styleclass="abc"
	type="text" value="en">
en
</Input>
</Panel>
</Panel>

</Viewcontainer>