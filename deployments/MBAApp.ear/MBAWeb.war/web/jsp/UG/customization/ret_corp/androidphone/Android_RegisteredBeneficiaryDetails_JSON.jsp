<%@ include file="CommonInclude.jsp" %>

{

<mba:set var="benfDetail" value="${ValueObject3}"/>	
"beneficiaryDetails":{
		"beneficaryName":"<mba:out value="${benfDetail.benfName}" />",
		
		"beneficaryNickName":"<mba:out value="${benfDetail.benfNickName}" />",
		
		"beneficaryAccountCurrency":"<mba:out name="BNF_ACCT_CRN" object="cache"/>",
		
		"beneficiaryId":"<mba:out value="${benfDetail.benfId}"/>",
		
		"beneficaryBankName":"<mba:out name="BNF_BANK_NAME" object="cache"/>",
		"bankType":"<mba:out name="BNF_BANK_TYPE" object="cache"/>",
		
		
		"beneficarybranchIden":"<mba:out name="BANK_IDEN" object="cache"/>",
		
		"beneficarycity":"<mba:out name="BNF_BANK_CITY" object="cache"/>",
		
		"beneficarybranch":"<mba:out name="BNF_OTHERBANK_BRANCH" object="cache"/>",
		"beneficaryIbanNo":"<mba:out name="BNF_IBAN_ACCT_NUMBER" object="cache"/>",
		"beneficaryCountry":"<mba:out name="BNF_BANK_COUNTRY" object="cache"/>",
		"benfUniqueCode":"<mba:out name="BNF_UNIQUE_CODE" object="cache"/>",
		"benfNetwork":"<mba:out name="NETWORK_ID" object="cache"/>",
		
		"bankRefNo":"<mba:out name="BNF_BANK_REFNO" object="cache"/>",
			
		<mba:if test="${USERTYPE eq '2'}">
			
		"beneficaryAccessType":"<mba:out name="ACCESS_TYPE" object="cache"/>",
								
		</mba:if>
		"beneficaryAccountNo":"<mba:out value="${benfDetail.benfAccountNo}"/>",

		
		"notificationChannel1" : "<mba:out value="${benfDetail.ntfChannel1}"/>",
		"notificationAddress1" : "<mba:out value="${benfDetail.ntfAddress1}"/>",
		
		"notificationChannel2" : "<mba:out value="${benfDetail.ntfChannel2}"/>",
		"notificationAddress2" : "<mba:out value="${benfDetail.ntfAddress2}"/>"
		
		},
		
"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
"mbParam": "<mba:mbparam />"

				
	}