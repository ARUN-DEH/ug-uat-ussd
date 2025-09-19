<%@ include file="AB_IncludeImports.jsp"%>
<ViewContainer id="AB_PrepaidServicesAcc2Voucher_Cnfm" layout="vertical" styleSheet="test">
	<Panel id="MainPanel" layout="vertical" styleClass="MainPanelStyle">
		<%@ include file="AB_Header_PrepaidServices.jsp"%>
		<Panel layout="Horizontal" styleClass="SubHeaderPanelStyle1111">
			<Label fontColor="#2A4756" fontSize="18" id="HeaderLabel112" left="1%" valign="middle">
				<fmt:message key="Prepaid.Services.Acc2Voucher"/>
		    </Label>
		</Panel>
	
		<Panel halign="center" id="LoginPanel" layout="vertical" sepSpacing="2" styleClass="TransactionPanelStyle">
			<Panel bgColor="#E6E6E6" halign="center" id="LPanel" layout="Horizontal" styleClass="PrepaidTransactionPanelStyle_1">
				<%@ include file="AB_Account_BreadCrumb_Step3.jsp"%>
			</Panel>
			
			<Panel halign="center" height="10%" layout="Horizontal" left="2%" top="29%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="10%" valign="middle">
					<fmt:message key="Prepaid.Services.FromAccount"/>
                </Label>
                
               <Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="55%" top="10%" valign="middle">
					 <mbaParams:value key="FromAccount"/>
                </Label>
			</Panel>
			
			<Panel halign="center" height="10%" layout="Horizontal" left="2%" top="43%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="10%" valign="middle">
					<fmt:message key="Prepaid.Services.Selected.Service"/>
                </Label>
                <Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="55%" top="10%" valign="middle">
					<mbaParams:value key="UNO"/>
                </Label>
			</Panel>
	
			<Panel halign="center" height="10%" layout="Horizontal" left="2%" top="56%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="10%" valign="middle">
					<fmt:message key="Prepaid.Services.Amount"/>
                </Label>
                <Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="55%" top="10%" valign="middle">
					<mbaParams:value key="AMT"/>
                </Label>
			</Panel>
					
            <Panel halign="center" height="8%" layout="Horizontal" left="2%" sepSpacing="35" top="90%" width="100%">
				<Button value="Continue" bgColor="#BDBDBD" border="5" borderColor="#000000" fontColor="#E1E1E1" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="34%" styleClass="Button_all" valign="middle" width="18%" type="submit">
					<fmt:message key="Button.Confirm"/>
                </Button>
                <!-- <Button value="Cancel" bgColor="#BDBDBD" fontColor="#B9B9B9" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="55%" styleClass="Button_all_cancel" valign="middle" width="15%" type="submit">
					<fmt:message key="Button.Cancel"/>
                </Button>-->
            </Panel>
		</Panel>
	</Panel>
	<mbaParams:mbparam/>
	<mbaParams:sessionKey/>		
</ViewContainer>