<%@ include file="AB_IncludeImports.jsp"%>
<ViewContainer id="AB_VoucherToAirtimeDirectTopUp_Cnfm" layout="vertical" styleSheet="AB_android_tablet_styles">
    <Panel id="MainPanel" layout="vertical" styleClass="MainPanelStyle">
	     <%@ include file="AB_Header_Vouchers.jsp"%>     
         <Panel layout="Horizontal" styleClass="SubHeaderPanelStyle1111">
		     <Label fontColor="#2A4756" fontSize="18" id="HeaderLabel112" left="1%" valign="middle">
			     <fmt:message key="Voucher.sub"/>
		     </Label>
		 </Panel>
		 
	     <Panel halign="center" id="LoginPanel" layout="vertical" sepSpacing="2" styleClass="TransactionPanelStyle">
		     <Panel bgColor="#E6E6E6" halign="center" id="LPanel" layout="Horizontal" styleClass="TransactionPanelStyle_5">
                 <%@ include file="AB_Cash_BreadCrumb_Step2.jsp"%>
             </Panel>

             <Panel halign="center" height="10%" layout="Horizontal" left="2%" top="22%" width="100%">
			     <Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="10%" valign="middle">
					 <fmt:message key="VoucherToAirtimeDirectTopUp.ReceiverName"/>
                 </Label>
                 <Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="55%" top="10%" valign="middle">
					 <mbaParams:value key="ReceiverName"/>
                 </Label>
		     </Panel>
		
		     <Panel halign="center" height="10%" layout="Horizontal" left="2%" top="30%" width="100%">
			     <Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="10%" valign="middle">
					 <fmt:message key="VoucherToAirtimeDirectTopUp.ReceiverID"/>
                 </Label>
                
                 <Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="55%" top="10%" valign="middle">
				     <mbaParams:value key="ReceiverID"/>
                 </Label>
		     </Panel>
		
		     <Panel halign="center" height="10%" layout="Horizontal" left="2%" top="38%" width="100%">
			     <Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="10%" valign="middle">
					 <fmt:message key="VoucherToAirtimeDirectTopUp.ReceiverMobileNumber"/>
                 </Label>
                 <Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="55%" top="10%" valign="middle">
					 <mbaParams:value key="ReceiverMobileNumber"/>
                 </Label>
		     </Panel>
		
		     <Panel halign="center" height="10%" layout="Horizontal" left="2%" top="46%" width="100%">
			     <Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="10%" valign="middle">
					 <fmt:message key="VoucherToAirtimeDirectTopUp.MNOType"/>
                 </Label>
                 <Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="55%" top="10%" valign="middle">
					 <mbaParams:value key="MNOType"/>
                 </Label>
		     </Panel>
		
		     <Panel halign="center" height="10%" layout="Horizontal" left="2%" top="54%" width="100%">
			     <Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="10%" valign="middle">
				     <fmt:message key="VoucherToAirtimeDirectTopUp.MobileNumber"/>
                 </Label>
                 <Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="55%" top="10%" valign="middle">
					 <mbaParams:value key="MobileNumber"/>
                 </Label>
		     </Panel>
	
		     <Panel halign="center" height="10%" layout="Horizontal" left="2%" top="62%" width="100%">
				 <Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="10%" valign="middle">
				     <fmt:message key="VoucherToAirtimeDirectTopUp.VoucherCode"/>
                 </Label>
                 <Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="55%" top="10%" valign="middle">
				     <mbaParams:value key="VoucherCode"/>
                 </Label>
             </Panel>
		
		     <Panel halign="center" height="10%" layout="Horizontal" left="2%" top="70%" width="100%">
			     <Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="10%" valign="middle">
					 <fmt:message key="VoucherToAirtimeDirectTopUp.Amount"/>
                 </Label>
                 <Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="55%" top="10%" valign="middle">
					 <fmt:message key="VoucherToAirtimeDirectTopUp.ZAR"/>
                 </Label>
                 <Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="60%" top="10%" valign="middle">
					 <mbaParams:value key="Amount"/>
                 </Label>
             </Panel>
		
		     <Panel halign="center" height="10%" layout="Horizontal" left="2%" top="78%" width="100%">
		         <Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="10%" valign="middle">
				     <fmt:message key="VoucherToAirtimeDirectTopUp.VoucherPin"/>
                 </Label>
                 <Input id="VoucherPin" autofocus="0" borderStyle="rounded" fontSize="8" left="55%" maxlength="5" name="input" placeholder="" type="text" width="12%" />
             </Panel>
	
             <Panel halign="center" height="8%" layout="Horizontal" left="2%" sepSpacing="35" top="90%" width="100%">
			     <Button value="Continue" type="submit" bgColor="#BDBDBD" border="5" borderColor="#000000" fontColor="#E1E1E1" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="34%" styleClass="Button_all" valign="middle" width="18%">
			         <fmt:message key="Button.Continue"/></Button>
             </Panel>
         </Panel>
     </Panel>
<mbaParams:mbparam/>
<mbaParams:sessionKey/>	
</ViewContainer>
