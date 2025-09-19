<%@ include file="AB_IncludeImports.jsp"%>
<ViewContainer id="AB_BlueCash_VoucherToPrepaidVASVoucher_Cnfm" layout="vertical" styleSheet="AB_android_tablet_styles">
   <Panel id="MainPanel" layout="vertical" styleClass="MainPanelStyle">
		<%@ include file="AB_Header_BlueCash.jsp"%>
		
		<Panel layout="Horizontal" styleClass="SubHeaderPanelStyle1111">
			<Label fontColor="#2A4756" fontSize="18" id="HeaderLabel112" left="1%" valign="middle">
				<fmt:message key="Voucher.To.PrepaidVoucher"/>
			</Label>
    	</Panel>
		<Panel halign="center" id="LoginPanel" layout="vertical" sepSpacing="2" styleClass="TransactionPanelStyle">
			<Panel bgColor="#5a9ae2" halign="center" id="LPanel" layout="Horizontal" styleClass="BlueCashTransactionPanelStyle_1">
				<%@ include file="AB_Cash_BreadCrumb_Step2.jsp"%>
        	</Panel>
        	
        	<Panel halign="center" height="7%" layout="Horizontal" left="2%" top="20%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="17" fontStyle="bold" id="HeaderLabel112" left="20%" top="12%" valign="middle">
					<fmt:message key="Voucher.VoucherToAccount.BeneficiaryDetails"/>
                </Label>
           	</Panel>
        	
			<Panel halign="center" height="8%" layout="Horizontal" left="2%" top="28%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="12%" valign="middle">
					<fmt:message key="Voucher.AccountToVoucher.Beneficiary"/>
                </Label>
                <Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="55%" top="12%" valign="middle">
					<mbaParams:value key="BeneficiaryName"/>
                </Label>                
			</Panel>
			
			<Panel halign="center" height="8%" layout="Horizontal" left="2%" top="37%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="12%" valign="middle">
					<fmt:message key="Voucher.VoucherToMCG.BeneficiaryID"/>
                </Label>
                <Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="55%" top="12%" valign="middle">
					<mbaParams:value key="BeneficiaryID"/>
                </Label> 
			</Panel>
			
			<Panel halign="center" height="8%" layout="Horizontal" left="2%" top="46%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="12%" valign="middle">
					<fmt:message key="Voucher.AccountToVoucher.BeneficiaryMobile"/>
                </Label>
                <Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="55%" top="12%" valign="middle">
					<mbaParams:value key="BeneficiaryMobile"/>
                </Label> 
			</Panel>
						
			<Panel halign="center" height="8%" layout="Horizontal" left="2%" top="55%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="12%" valign="middle">
					<fmt:message key="Voucher.VoucherToVASVoucher.Service"/>
                </Label>
                <Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="55%" top="12%" valign="middle">
					<mbaParams:value key="Service"/>
                </Label> 
			</Panel>
			
			<Panel halign="center" height="8%" layout="Horizontal" left="2%" top="64%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="12%" valign="middle">
					<fmt:message key="Voucher.VoucherToVASVoucher.VoucherAmt"/>
                </Label>
                <Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="55%" top="12%" valign="middle">
					<mbaParams:value key="VoucherAmount"/>
                </Label> 
			</Panel>	
			
			<Panel halign="center" height="8%" layout="Horizontal" left="2%" top="73%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="12%" valign="middle">
					<fmt:message key="Voucher.VoucherToAccount.VoucherCode"/>
                </Label>
                <Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="55%" top="12%" valign="middle">
					<mbaParams:value key="VoucherCode"/>
                </Label> 
			</Panel>
			
			<Panel halign="center" height="8%" layout="Horizontal" left="2%" top="82%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="12%" valign="middle">
					<fmt:message key="Voucher.VoucherToAccount.VoucherPin"/>
                </Label>
                <Input id="VoucherPin" autofocus="0" borderStyle="rounded" fontSize="15" left="55%" name="input" placeholder="" type="password" width="23%" />
			</Panel>				
			
          	<Panel halign="center" height="8%" layout="Horizontal" left="2%" sepSpacing="35" top="91%" width="100%">
                 <Button id="Continue" valign="middle" type="submit" value="Continue" styleClass="Button_all" height="100%" width="20%" left="30%"> 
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