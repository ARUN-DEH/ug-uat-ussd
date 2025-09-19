<%@ include file="AB_IncludeImports.jsp"%>
<ViewContainer id="AB_BlueCash_VoucherToMCG_Txn" layout="vertical" styleSheet="AB_android_tablet_styles">
   <Panel id="MainPanel" layout="vertical" styleClass="MainPanelStyle">
		<%@ include file="AB_Header_BlueCash.jsp"%>
		<Panel layout="Horizontal" styleClass="SubHeaderPanelStyle1111">
			<Label fontColor="#2A4756" fontSize="18" id="HeaderLabel112" left="1%" valign="middle">
				<fmt:message key="Voucher.To.MCG"/>		
		    </Label>
		</Panel>
		
		<Panel halign="center" id="LoginPanel" layout="vertical" sepSpacing="2" styleClass="TransactionPanelStyle">
			<Panel bgColor="#CD5637" halign="center" id="LPanel" layout="Horizontal" styleClass="TransactionPanelStyle_5">
				<%@ include file="AB_Cash_BreadCrumb_Step1.jsp"%>
        	</Panel>
        	
        	<Panel halign="center" height="8%" layout="Horizontal" left="2%" top="20%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="17" fontStyle="bold" id="HeaderLabel112" left="20%" top="12%" valign="middle">
					<fmt:message key="Voucher.VoucherToAccount.BeneficiaryDetails"/>
                </Label>
           	</Panel>
        	
			<Panel halign="center" height="8%" layout="Horizontal" left="2%" top="29%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="12%" valign="middle">
					<fmt:message key="Voucher.AccountToVoucher.Beneficiary"/>
                </Label>
                <Input id="BeneficiaryName" autofocus="0" borderStyle="rounded" fontSize="15" left="55%" maxlength="160" name="input" placeholder="" type="text" width="23%" />
			</Panel>
			
			<Panel halign="center" height="8%" layout="Horizontal" left="2%" top="38%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="12%" valign="middle">
					<fmt:message key="Voucher.VoucherToMCG.BeneficiaryAccount"/>
                </Label>
                <Input id="BeneficiaryAccount" autofocus="0" borderStyle="rounded" fontSize="15" left="55%" maxlength="50" name="input" placeholder="" type="text" width="23%" />
			</Panel>
			
			<Panel halign="center" height="8%" layout="Horizontal" left="2%" top="47%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="12%" valign="middle">
					<fmt:message key="Voucher.VoucherToMCG.BeneficiaryID"/>
                </Label>
                <Input id="BeneficiaryID" autofocus="0" borderStyle="rounded" fontSize="15" left="55%" maxlength="25" name="input" placeholder="" type="text" width="23%" />
			</Panel>
						
			<Panel halign="center" height="8%" layout="Horizontal" left="2%" top="56%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="12%" valign="middle">
					<fmt:message key="Voucher.AccountToVoucher.BeneficiaryMobile"/>
                </Label>
                <Input id="BeneficiaryMobile" autofocus="0" borderStyle="rounded" fontSize="15" left="55%" maxlength="10" name="input" placeholder="" type="text" width="23%" />
			</Panel>
			
			
			<Panel halign="center" height="8%" layout="Horizontal" left="2%" top="65%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="12%" valign="middle">
					<fmt:message key="Voucher.VoucherToAccount.VoucherCode"/>
                </Label>
                <Input id="VoucherCode" autofocus="0" borderStyle="rounded" fontSize="15" left="55%" maxlength="15" name="input" placeholder="" type="text" width="23%" />
			</Panel>
			
			<Panel halign="center" height="8%" layout="Horizontal" left="2%" top="74%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="12%" valign="middle">
					<fmt:message key="Voucher.AccountToVoucher.Amount"/>
                </Label>
                <Input id="Amount" autofocus="0" borderStyle="rounded" fontSize="15" left="55%" maxlength="18" name="input" placeholder="" type="text" width="23%" />
			</Panel>			
			
          	<Panel halign="center" height="8%" layout="Horizontal" left="2%" sepSpacing="35" top="84%" width="100%">
                 <Button id="Continue" valign="middle" type="submit" value="Continue" styleClass="Button_all" height="100%" width="20%" left="30%"> 
                  	<fmt:message key="Button.Continue"/>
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