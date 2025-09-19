<%@ include file="AB_IncludeImports.jsp"%>
<ViewContainer id="AB_VoucherToAirtimeVoucherTopUp_Cnfm" layout="vertical" styleSheet="AB_android_tablet_styles">
    <Panel id="MainPanel" layout="vertical" styleClass="MainPanelStyle">
	    <%@ include file="AB_Header_Vouchers.jsp"%>     
        <Panel layout="Horizontal" styleClass="SubHeaderPanelStyle1111">
			<Label fontColor="#2A4756" fontSize="18" id="HeaderLabel112" left="1%" valign="middle">
					<fmt:message key="Voucher.Vouchertopup"/>
		    </Label>
		</Panel>
		
	    <Panel halign="center" id="LoginPanel" layout="vertical" sepSpacing="2" styleClass="TransactionPanelStyle">
		    <Panel bgColor="#E6E6E6" halign="center" id="LPanel" layout="Horizontal" styleClass="TransactionPanelStyle_5">
                <%@ include file="AB_Cash_BreadCrumb_Step2.jsp"%>
            </Panel>

            <Panel halign="center" height="10%" layout="Horizontal" left="2%" top="22%" width="100%">
			    <Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="10%" valign="middle">
					<fmt:message key="VoucherToAirtimeVoucherTopUp.ReceiverName"/>
                </Label>
                
               <Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="55%" top="10%" valign="middle">
					<mbaParams:value key="ReceiverName"/>
               </Label>
		   </Panel>
		   
		   <Panel halign="center" height="10%" layout="Horizontal" left="2%" top="29%" width="100%">
			   <Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="10%" valign="middle">
			       <fmt:message key="VoucherToAirtimeVoucherTopUp.ReceiverID"/>
               </Label>
                
               <Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="55%" top="10%" valign="middle">
					<mbaParams:value key="ReceiverID"/>
               </Label>
		    </Panel>
		    
		    <Panel halign="center" height="10%" layout="Horizontal" left="2%" top="36%" width="100%">
			    <Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="10%" valign="middle">
					<fmt:message key="VoucherToAirtimeVoucherTopUp.ReceiverMobileNumber"/>
                </Label>
                
                <Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="55%" top="10%" valign="middle">
					<mbaParams:value key="ReceiverMobileNumber"/>
                </Label>
		    </Panel>
		    
		    <Panel halign="center" height="10%" layout="Horizontal" left="2%" top="43%" width="100%">
			    <Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="10%" valign="middle">
					<fmt:message key="VoucherToAirtimeVoucherTopUp.MNOType"/>
                </Label>
                
                <Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="55%" top="10%" valign="middle">
					<mbaParams:value key="MNOType"/>
                </Label>
		    </Panel>
		    
		    <Panel halign="center" height="10%" layout="Horizontal" left="2%" top="50%" width="100%">
			    <Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="10%" valign="middle">
				    <fmt:message key="VoucherToAirtimeVoucherTopUp.MobileNumber"/>
                </Label>
                
               <Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="55%" top="10%" valign="middle">
					<mbaParams:value key="MobileNumber"/>
               </Label>
		   </Panel>
	
		   <Panel halign="center" height="10%" layout="Horizontal" left="2%" top="57%" width="100%">
		       <Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="10%" valign="middle">
				   <fmt:message key="VoucherToAirtimeVoucherTopUp.VoucherCode"/>
               </Label>
                
               <Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="55%" top="10%" valign="middle">
			       <mbaParams:value key="VoucherCode"/>
               </Label>
           </Panel>
		
		   <Panel halign="center" height="10%" layout="Horizontal" left="2%" top="64%" width="100%">
		       <Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="10%" valign="middle">
			       <fmt:message key="VoucherToAirtimeVoucherTopUp.AirtimeValue"/>
               </Label>
               <Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="55%" top="10%" valign="middle">
			       <fmt:message key="VoucherToAirtimeVoucherTopUp.ZAR"/>
               </Label>
               <Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="60%" top="10%" valign="middle">
			       <mbaParams:value key="AirtimeValue"/>
               </Label>
           </Panel>
		
           <Panel halign="center" height="10%" layout="Horizontal" left="2%" top="71%" width="100%">
		       <Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="10%" valign="middle">
			       <fmt:message key="VoucherToAirtimeVoucherTopUp.Amount"/>
               </Label>
               <Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="55%" top="10%" valign="middle">
			       <mba:out value="${ValueObject1.currency}"/> 
               </Label>
               <Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="60%" top="10%" valign="middle">
			       <mba:out value="${ValueObject1.amount}"/> 
               </Label>
           </Panel>
           
		   <Panel halign="center" height="10%" layout="Horizontal" left="2%" top="78%" width="100%">
		       <Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="10%" valign="middle">
				   <fmt:message key="VoucherToAirtimeVoucherTopUp.VoucherPin"/>
               </Label>
               <Input id="VoucherPin" autofocus="0" borderStyle="rounded" fontSize="8" left="55%" maxlength="7" name="input" placeholder="" type="text" width="12%" />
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