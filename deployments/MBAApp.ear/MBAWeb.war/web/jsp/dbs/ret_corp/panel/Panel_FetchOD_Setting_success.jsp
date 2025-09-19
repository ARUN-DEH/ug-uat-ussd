<%@ include file="CommonInclude.jsp"%><Viewcontainer
	id="Panel_FetchOD_Setting_success" pagetype="new"
	styleclass="clsFMBViewcontainer">
<Panel id="master_panel" styleclass="clsFMBmasterpanelstyle">
<Panel id="header_panel" styleclass="clsFMBHeaderPanel"><%@ include
	file="Panel_Header.jsp"%></Panel>
	<Panel id="Moduleheaderpanel" styleclass="clsFMBModuleHeaderPanel">
<Panel id="module_panel" styleclass="clsFMBModulecontentpnl">
<Label id="moduleheaderlabel" styleclass="clsFMBModuleLabel"><mba:message key="Panel.Label.OverDraftSetting" /></Label>
</Panel>
</Panel>
<Panel id="body_panel" styleclass="clsFMBBodyPanel">
 <Panel id="body_panel" styleclass="clsFMBBodyPanel" >
     	<Panel id="ResponseMsgPanel" styleclass="clsFMBMailsDetailsPanel"  >        		
	         <Label id="Responsemessagelabel" styleclass="clsFMBLabelMedium"  >
	        ${messageDesc}
	         	<%-- <mba:message key="ChangeAccountnickname.message" /> --%>
	         </Label>
     	 </Panel>
       <Button id="CancelRq" name="CancelRq" styleclass="clsFMBSingleButton"  type="button" anchor="Panel_ServiceRqs" >
       		<mba:message key="ChangeAccountnickname.Button.OK" />
       </Button>
      </Panel> 

	</Panel></Panel>
<SessKey>
<mba:out name="SESSION_KEY" object="cache" /></SessKey>
<mba:mbparam /></Viewcontainer>