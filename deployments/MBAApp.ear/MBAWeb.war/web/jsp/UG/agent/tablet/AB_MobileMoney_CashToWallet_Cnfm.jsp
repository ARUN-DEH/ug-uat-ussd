<%@ include file="AB_IncludeImports.jsp"%>
<ViewContainer id="AB_MobileMoney_CashToWallet_Cnfm" layout="vertical" styleSheet="test">
   <Panel id="MainPanel" layout="vertical" styleClass="MainPanelStyle">
		<%@ include file="AB_Header_MobileMoney.jsp"%>
		<Panel layout="Horizontal" styleClass="SubHeaderPanelStyle1111">
			<Label fontColor="#2A4756" fontSize="18" id="HeaderLabel112" left="1%" valign="middle">
				<fmt:message key="Mobile.Money.Cash.Mobile.Wallet"/>
		    </Label>
		</Panel>
		<Panel halign="center" id="LoginPanel" layout="vertical" sepSpacing="2" styleClass="TransactionPanelStyle">
			<Panel bgColor="#E6E6E6" halign="center" id="LPanel" layout="Horizontal" styleClass="MobileMoneyTransactionPanelStyle_1">
           		<%@ include file="AB_Cash_BreadCrumb_Step2.jsp"%>
			</Panel>
			
			<Panel halign="center" height="10%" layout="Horizontal" left="2%" top="29%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="10%" valign="middle">
					<fmt:message key="Mobile.Money.WalletName"/>
                </Label>
               <Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="55%" top="10%" valign="middle">
					<mbaParams:value key="WalletName"/>
                </Label>
			</Panel>
			
			<Panel halign="center" height="10%" layout="Horizontal" left="2%" top="41%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="10%" valign="middle">
					<fmt:message key="Mobile.Money.WalletNumber"/>
                </Label>
                <Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="55%" top="10%" valign="middle">
					<mbaParams:value key="WalletNumber"/>
                </Label>
			</Panel>
			
			<Panel halign="center" height="10%" layout="Horizontal" left="2%" top="53%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="10%" valign="middle">
					<fmt:message key="Mobile.Money.Amount"/>
                </Label>
                <Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="55%" top="10%" valign="middle">
					<mbaParams:value key="AmountCC"/>
                </Label>
                <Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="60%" top="10%" valign="middle">
					<mbaParams:value key="Amount"/>
                </Label>
			</Panel>
			
			<Panel halign="center" height="10%" layout="Horizontal" left="2%" top="65%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="10%" valign="middle">
					 <fmt:message key="Mobile.Money.DepositorName"/>
                </Label>
                <Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="55%" top="10%" valign="middle">
					<mbaParams:value key="DepositorName"/>
                </Label>
			</Panel>
			
			<Panel halign="center" height="10%" layout="Horizontal" left="2%" top="77%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="10%" valign="middle">
					 <fmt:message key="Mobile.Money.DepositorMobileNumber"/>
                </Label>
                <Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="55%" top="10%" valign="middle">
					<mbaParams:value key="DepositorMobileNo"/>
                </Label>
			</Panel>
			
          	<Panel halign="center" height="8%" layout="Horizontal" left="2%" sepSpacing="35" top="90%" width="100%">
                 <Button id="Confirm_Button" valign="middle" type="submit" value="Confirm" styleClass="Button_all" height="100%" width="20%" left="30%">
			        <fmt:message key="Button.Confirm"/> 
                  </Button>
                  <Button id="Cancel_Button" valign="middle" type="submit" value="CancelRq"  height="100%" width="20%" left="55%" styleClass="Button_all_cancel"> 
                  	<fmt:message key="Button.Cancel"/>
                  </Button>
        	</Panel>    
	  	</Panel>
	</Panel>
<mbaParams:mbparam/>
<mbaParams:sessionKey/>		
</ViewContainer>
