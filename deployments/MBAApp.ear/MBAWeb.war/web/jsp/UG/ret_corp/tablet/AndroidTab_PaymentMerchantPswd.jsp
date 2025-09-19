<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_PaymentMerchantPswd" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">

	<Panel id="Payment_PNL_Workflow" sepspacing="0">

		<Panel id="help" styleclass="Transfers_Panel_Components_Help">
			<mba:Help/>
		</Panel>

		<mba:set var="selectedAccIndex" value="${DEBIT_ACCOUNT}"></mba:set>
		<mba:forEach items="${ValueObject1}" var="accountdetails" varStatus="position">
			<mba:set var="currentIndex" value="${position.index}"></mba:set>
				<mba:choose>
				<mba:when test="${selectedAccIndex eq currentIndex}">
		<Panel id="from" styleclass="Transfers_Panel_Components">
			<Label id="Payment_LBL_ACC_NUMBER" styleclass="ACop_LBL_accDetleftAdhoc"><mba:message key="IMPSTransfer.From_Account_Number"/></Label>

			<Label id="Payment_LBL_ACC_ID" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out value="${accountdetails.accountNumber}" entity="ACCOUNTID"/>
			</Label>
		</Panel>
		<Input type="text" id="USER_ACCOUNT" name="USER_ACCOUNT"  value="<mba:out value="${accountdetails.accountNumber}"/>" hidden="1" />   
		<Input type="text" id="INIT_BRANCH_CODE" name="INIT_BRANCH_CODE" value="<mba:out value="${accountdetails.accountBranchCode}"/>" hidden="1" />   
		<Input type="text" id="CP_CRN_CODE" name="CP_CRN_CODE" value="<mba:out value="${accountdetails.currencyCode}"/>" hidden="1" />   
		</mba:when>
		</mba:choose>
		</mba:forEach>
		
		<Panel id="Merchant" styleclass="Transfers_Panel_Components">
			<Label id="Payment_LBL_MMID" styleclass="ACop_LBL_accDetleftAdhoc"><mba:message key="IMPSTransfer.Merchant_MMID"/></Label>

			<Label id="Payment_LBL_MMID_Val" styleclass="ACop_LBL_accDetRightTransfer">
				${MMID}
			</Label>
		</Panel>

		<Panel id="Mobile" styleclass="Transfers_Panel_Components">
			<Label id="Payment_LBL_MOB_NUM" styleclass="ACop_LBL_accDetleftAdhoc">
				<mba:message key="IMPSTransfer.Merchant_Mobile_Number"/>
			</Label>

			<Label id="Payment_LBL_MOBILE_NUMBER" styleclass="ACop_LBL_accDetRightTransfer">
				${MobileNumber}
			</Label>
		</Panel>

		<Panel id="Amount" styleclass="Transfers_Panel_Components">
			<Label id="Payment_LBL_Amount" styleclass="ACop_LBL_accDetleftAdhoc">
					<mba:message key="IMPSTransfer.Amount"/>
			</Label>

			<Label id="Payment_LBL_ENTRY_AMT" styleclass="ACop_LBL_accDetRightTransfer">
				${ENTRY_AMT} INR
			</Label>
		</Panel>

		
		<Panel id="Reference" styleclass="Transfers_Panel_Components">
			<Label id="Payment_LBL_Reference" styleclass="ACop_LBL_accDetleftAdhoc">
				<mba:message key="IMPSTransfer.Reference"/>
			</Label>

			<Label id="Payment_LBL_Reference_Val" styleclass="ACop_LBL_accDetRightTransfer">
				${REFERENCE}
			</Label>
		</Panel>
		
			<Panel id="line" styleclass="Transfers_Panel_Components">
			<Image id="Payment_IMG_Page_Seperator" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style"/>
		</Panel>
		
		<mba:authorization/>

	


		<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="24" layout="horizontal" >
			<Button id="ResetMerchantPay" name="ResetMerchantPay" type="submit" value="Login" styleclass="Button_rightGrey_TransferMain" bgimagesrc="secondary_action_grey.png">
				<mba:message key="IMPSManageBenf.Cancel"/>
			</Button>
			<Button id="SubmitIMPSMerchantPayment" name="SubmitIMPSMerchantPayment" type="submit" value="Login" styleclass="Button_rightGrey_TransferMainRight" bgimagesrc="primary_action_blue.png">
				<mba:message key="IMPSManageBenf.Submit"/>
			</Button>
		</Panel>
		
		<mba:if test="${not empty (REFERENCE)}">
						<Input type="text" id="REFERENCE" name="REFERENCE" value="<mba:out name="REFERENCE" object="cache"/>" hidden="1" />
						</mba:if>
					
	
						<Input type="number" id="MMID" name="MMID" value="<mba:out name="MMID" object="cache"/>" hidden="1" />
						<Input type="number" id="MobileNumber" name="MobileNumber" value="<mba:out name="MobileNumber" object="cache"/>" hidden="1" />
						<Input type="number" id="ENTRY_AMT" name="ENTRY_AMT" value="<mba:out name="ENTRY_AMT" object="cache"/>" hidden="1" />
						
						<Input type="text" id="FMB_PAGE" name="FMB_PAGE"  value="AndroidTab_PaymentMerchantPswd" hidden="1" />

	</Panel>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>
</Viewcontainer>