<%@ include file="CommonInclude.jsp"%><Viewcontainer
	id="Panel_PersonalProfile_UpdateNickname_Success" pagetype="new"
	styleclass="clsFMBViewcontainer">
<Panel id="master_panel" styleclass="clsFMBmasterpanelstyle">
<Panel id="header_panel" styleclass="clsFMBHeaderPanel"><%@ include
	file="Panel_Header.jsp"%></Panel>
	<Panel id="Moduleheaderpanel" styleclass="clsFMBModuleHeaderPanel">
<Panel id="module_panel" styleclass="clsFMBModulecontentpnl">
<Label id="moduleheaderlabel" styleclass="clsFMBModuleLabel"><mba:message key="UserPersonalization.UpdateDetails.NickNameList.Header" /></Label>
</Panel>
<Panel id="module_fav_panel" styleclass="clsFMBFavPanel">
<mba:favorite />
</Panel>
<Panel id="module_help_panel" styleclass="clsFMBHelpPanel">
<mba:Help />
</Panel>
</Panel>
<Panel id="body_panel" styleclass="clsFMBBodyPanel">
 <Panel id="body_panel" styleclass="clsFMBBodyPanel" >
     	<Panel id="ResponseMsgPanel" styleclass="clsFMBMailsDetailsPanel"  >        		
	         <Label id="Responsemessagelabel" styleclass="clsFMBLabelMedium"  >
	        ${MESSAGE_SUCCESS}
	         	<%-- <mba:message key="ChangeAccountnickname.message" /> --%>
	         </Label>
     	 </Panel>
       <Button id="CancelRq" name="CancelRq" styleclass="clsFMBSingleButton"  type="button" anchor="Panel_PersonalProfile_UpdateNickName_Contd" >
       		<mba:message key="ChangeAccountnickname.Button.OK" />
       </Button>
      </Panel> 
	</Panel></Panel>
<SessKey>
<mba:out name="SESSION_KEY" object="cache" /></SessKey>
<mba:mbparam /></Viewcontainer>