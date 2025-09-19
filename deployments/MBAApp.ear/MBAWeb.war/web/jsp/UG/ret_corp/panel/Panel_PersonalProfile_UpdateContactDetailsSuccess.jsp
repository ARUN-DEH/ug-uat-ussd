<%@ include file="CommonInclude.jsp"%><Viewcontainer
	id="Panel_PersonalProfile_UpdateContactDetailsSuccess" pagetype="New"
	styleclass="clsFMBViewcontainer">
<Panel id="master_panel" styleclass="clsFMBmasterpanelstyle">
	
		<Panel id="module_header" styleclass="clsFMBModuleHeaderPanel">
			<Panel id="back_panel" styleclass="clsFMBModuleHeaderPanel15pc"  >
					<mba:hook key="BUTTON|#handleback" pageName="HANDLEBACK" /> 
			</Panel>
			<Panel id="pnl_modulelabel" styleclass="clsFMBModulecontentpnl">
				<Label id="module_label" styleclass="clsFMBModuleLabel"><mba:message key="UserPersonalization.UpdateDetails.ChangeUpdateContactLabel" /></Label>
			</Panel>
			<Panel id="back_panel" styleclass="clsFMBModuleHeaderPanel15pc"  ></Panel> 
</Panel>

		
<Label id="HeaderBorderLine" name="HeaderBorderLine"
	styleclass="EB_clsFMBLineStyle"></Label>
<Panel id="bodyPanel" styleclass="clsFMBBodyPanel">
<Panel id="pnl_status" styleclass="EB_SuccessMessagePanel">
<Label id="lbl_successMsg" styleclass="EB_clsFMBSuccessLabel"><mba:out
		name="messageDesc" object="cache" /></Label></Panel>
<Panel id="pnl_buttons" styleclass="clsFMBSingleButtonPanel">
<Button anchor="Panel_PersonalProfileMenuRq"
	id="PersonalProfileUpdateContactDetailsSuccess"
	styleclass="clsFMBSingleContinueButton">
	<mba:message key="UserPersonalization.SuccessButtonLabel" />
</Button>
</Panel></Panel></Panel>
<SessKey>
<mba:out name="SESSION_KEY" object="cache" /></SessKey>
<mba:mbparam /></Viewcontainer>