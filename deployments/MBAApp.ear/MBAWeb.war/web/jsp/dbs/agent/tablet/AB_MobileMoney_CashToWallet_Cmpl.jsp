<%@ include file="AB_IncludeImports.jsp"%>
<ViewContainer id="AB_MobileMoney_CashToWallet_Cmpl" layout="vertical" styleSheet="test">
   <Panel id="MainPanel" layout="vertical" styleClass="MainPanelStyle">
  		<%@ include file="AB_Header_MobileMoney.jsp"%>
		<Panel layout="Horizontal" styleClass="SubHeaderPanelStyle1111">
			<Label fontColor="#2A4756" fontSize="18" id="HeaderLabel112" left="1%" valign="middle">
				<fmt:message key="Mobile.Money.Cash.Mobile.Wallet"/>
		    </Label>
		</Panel>
		<Panel halign="center" id="LoginPanel" layout="vertical" sepSpacing="2" styleClass="TransactionPanelStyle">
			<Panel bgColor="#E6E6E6" halign="center" id="LPanel" layout="Horizontal" styleClass="MobileMoneyTransactionPanelStyle_1">
				<%@ include file="AB_Cash_BreadCrumb_Step3.jsp"%>
         	</Panel>
         	
			<Panel halign="center" height="10%" layout="Horizontal" left="2%" top="29%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="10%">
					<mbaParams:value key="TRAN_MESSAGE"/>
                </Label>
                <Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="64%">
					<mbaParams:value key="TRAN_ID"/>
                </Label>
			</Panel>
			
            <Panel halign="center" height="8%" layout="Horizontal" left="2%" sepSpacing="35" top="90%" width="100%">
                <Button id="Ok_Button" valign="middle" type="submit" value="Ok" styleClass="Button_all" height="100%" width="15%" left="45%">Ok</Button>
            </Panel>
		</Panel>
	</Panel>
<mbaParams:mbparam/>
<mbaParams:sessionKey/>		
</ViewContainer>
