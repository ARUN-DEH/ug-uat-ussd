<%@ include file="CommonInclude.jsp" %>


<Viewcontainer id="ForgotUserIdConfirmation" styleclass="clsFMBViewcontainer" pagetype="New" >
	 <Panel id="master_panel" styleclass="clsFMBmasterpanelstyle" showscrollbar="both" sepspacing="0">
    <Panel id="header_panel" styleclass="clsFMBHeaderPanel"><%@ include
		file="Panel_Header.jsp"%>
	  </Panel>
          
       <Panel id="moduleheaderpanel" styleclass="clsFMBModuleHeaderPanel" >			         
					       <Panel id="module_panel" styleclass="clsFMBModulecontentpnl" >
					         <Label id="module_label" styleclass="clsFMBModuleLabel" >
					         <mba:message key="ForgotUserid.Label.module" /></Label>
					       </Panel>
					       <Panel id="module_fav_panel" styleclass="clsFMBFavPanel">
			<mba:favorite />
		</Panel>
		<Panel id="module_help_panel" styleclass="clsFMBHelpPanel">
			<mba:Help />
		</Panel>
		</Panel>
	  
	
   	 <Panel id="body_panel" styleclass="clsFMBBodyPanel" >
     	
     	<Panel id="ResponseMsgPanel" styleclass="clsFMBMailsDetailsPanel"  >        		
	         <Label id="Responsemessagelabel" styleclass="clsFMBLabelMedium"  >
	         	${SUCCESS_MESSAGE}
	         </Label>
     	 </Panel>
       <Button id="CancelRq" name="CancelRq" styleclass="clsFMBSingleButton"  type="button" anchor="Panel_LoginRq_UserPwd" >
       		<mba:message key="ForgotUserid.Button.OK" />
       </Button>

      </Panel> 
      </Panel>

</Viewcontainer>