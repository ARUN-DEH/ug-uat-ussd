<%@ include file="AB_IncludeImports.jsp"%>
<ViewContainer id="AB_PrepaidServicesSubMenu" layout="vertical" styleSheet="test">
	<Panel id="MainPanel" layout="vertical" styleClass="MainPanelStyle">
		<%@ include file="AB_Header_PrepaidServices.jsp"%>	
		<Panel halign="center" id="LoginPanel" layout="vertical" sepSpacing="2" styleClass="TransactionPanelStyle_submenu">
			<mba:menuAccess menuid="VP-AVAS">
				<Panel bgColor="#E6E6E6" layout="Horizontal" styleClass="PanelStyle_1_submenu_paybiller">
					<Button anchor="AB_PrepaidServicesAcc2Voucher" bgColor="#E6E6E6" id="ML_LOGIN_Button" styleClass="PrepaidBlockButtonStyle6" type="button" value="account">
			        </Button>
				    <Label id="HeaderLabel112" styleClass="PanelLabel">
						<fmt:message key="Prepaid.Services.Acc2Voucher"/> 
					</Label>
				    <Label id="HeaderLabel112" styleClass="PanelLabel_1">
						<fmt:message key="Prepaid.Services.Acc2Voucher.Sub"/>
				    </Label>
				</Panel>
			</mba:menuAccess>
			<mba:menuAccess menuid="VP-CVAS">		
				<Panel bgColor="#E6E6E6" layout="Horizontal" styleClass="PanelStyle_1_submenu1_paybiller">
					<Button anchor="AB_PrepaidServicesCash2Voucher" bgColor="#E6E6E6" id="ML_LOGIN_Button" styleClass="PrepaidBlockButtonStyle6" type="button" value="account">
			    	 </Button>
				     <Label id="HeaderLabel112" styleClass="PanelLabel">
						<fmt:message key="Prepaid.Services.Cash2Voucher"/> 
				     </Label>
				     <Label id="HeaderLabel112" styleClass="PanelLabel_1">
						<fmt:message key="Prepaid.Services.Cash2Voucher.Sub"/>
				     </Label>
				</Panel>
			</mba:menuAccess>	
		</Panel>
	</Panel>
	<mbaParams:mbparam/>
	<mbaParams:sessionKey/>	
</ViewContainer>