<%@ include file="AB_IncludeImports.jsp"%>
<ViewContainer id="AB_BlueCash_VoucherToPrepaidVASVoucher_Txn" layout="vertical" styleSheet="AB_android_tablet_styles">
   <Panel id="MainPanel" layout="vertical" styleClass="MainPanelStyle">
		<%@ include file="AB_Header_BlueCash.jsp"%>
		
		<Panel layout="Horizontal" styleClass="SubHeaderPanelStyle1111">
			<Label fontColor="#2A4756" fontSize="18" id="HeaderLabel112" left="1%" valign="middle">
				<fmt:message key="Voucher.To.PrepaidVoucher"/>
		   </Label>
    	</Panel>
		
 		<Panel vscrollable="true" halign="center" id="LoginPanel" layout="vertical" sepSpacing="2" styleClass="TransactionPanelStyle">
			<Panel bgColor="#CD5637" halign="center" id="LPanel" layout="Horizontal" styleClass="BlueCashTransactionPanelStyle_1">
				<%@ include file="AB_Cash_BreadCrumb_Step1.jsp"%>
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
                <Input id="BeneficiaryName" autofocus="0" borderStyle="rounded" fontSize="15" left="55%" maxlength="160" name="input" placeholder="" type="text" width="23%" />
			</Panel>
			
			<Panel halign="center" height="8%" layout="Horizontal" left="2%" top="37%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="12%" valign="middle">
					<fmt:message key="Voucher.VoucherToMCG.BeneficiaryID"/>
                </Label>
                <Input id="BeneficiaryID" autofocus="0" borderStyle="rounded" fontSize="15" left="55%" maxlength="25" name="input" placeholder="" type="text" width="23%" />
			</Panel>
			
			<Panel halign="center" height="8%" layout="Horizontal" left="2%" top="46%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="12%" valign="middle">
					<fmt:message key="Voucher.AccountToVoucher.BeneficiaryMobile"/>
                </Label>
                <Input id="BeneficiaryMobile" autofocus="0" borderStyle="rounded" fontSize="15" left="55%" maxlength="10" name="input" placeholder="" type="text" width="23%" />
			</Panel>
						
				<Panel halign="center" height="8%" layout="Horizontal" left="2%" top="55%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="12%" valign="middle">
					<fmt:message key="Voucher.VoucherToVASVoucher.Service"/>
            	</Label>
            	<Select id="Service" fontSize="15" height="95%" left="55%" name="selectbox" placeholder="Select" valign="top" viewMode="picker" width="23%">
                	<Option value="-1"><fmt:message key="Select.Select"/></Option>
                	<mba:forEach items="${ValueObject7}" var="VASservice">
	                	<mba:set var="serv"><mbaParams:value key="Service"/></mba:set>
	                	<Option value="<mba:out value="${VASservice.name}"/>"
	                		<mba:if test='${serv eq VASservice.name}'>
								selected="1"
							</mba:if>	
	    	            ><mba:out value="${VASservice.name}"/></Option>
	        	    </mba:forEach>   
            	</Select>
			</Panel>
			
			<Panel halign="center" height="8%" layout="Horizontal" left="2%" top="64%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="12%" valign="middle">
					<fmt:message key="Voucher.VoucherToVASVoucher.VoucherAmt"/>
            	</Label>
            	<Select id="VoucherAmount" fontSize="15" height="95%" left="55%" name="selectbox" placeholder="Select" valign="top" viewMode="picker" width="23%">
                	<Option value="-1"><fmt:message key="Select.Select"/></Option>
                	<mba:forEach items="${ValueObject3}" var="voucheramount">
	                	<mba:set var="vouchamt"><mbaParams:value key="VoucherAmount"/></mba:set>
	                	<Option value="<mba:out value="${voucheramount.name}"/>"
	                		<mba:if test='${vouchamt eq voucheramount.name}'>
								selected="1"
							</mba:if>	
	    	            ><mba:out value="${voucheramount.name}"/></Option>
	        	    </mba:forEach>   
            	</Select>
			</Panel>
			
			<Panel halign="center" height="8%" layout="Horizontal" left="2%" top="73%" width="100%">
				<Label fontColor="#FFFFFF" fontSize="17" fontStyle="normal" id="HeaderLabel112" left="20%" top="12%" valign="middle">
					<fmt:message key="Voucher.VoucherToAccount.VoucherCode"/>
                </Label>
                 <Input id="VoucherCode" autofocus="0" borderStyle="rounded" fontSize="15" left="55%" maxlength="15" name="input" placeholder="" type="text" width="23%" />
			</Panel>
						
          	<Panel halign="center" height="8%" layout="Horizontal" left="2%" sepSpacing="82" top="93%" width="100%">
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