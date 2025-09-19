<%@ include file="CommonInclude.jsp" %>
{
		<mba:fpmtc property="enrolmentMode" fileName="mBanking.properties"/>
			"enrolmentMode":"<mba:out name="enrolmentMode" object="cache"/>",
			<mba:if test="${not empty enrolmentMode && enrolmentMode eq 'User Choice'}">
		<mba:fpmtc property="newUserMessage" fileName="mBankingErrorMessage.properties"/>
			"message":"<mba:out name="newUserMessage" object="cache"/>",
			</mba:if>
			"salutation":<mba:out name="SALUTATIONS_LIST" object="cache"/>,
			"gender":<mba:out name="GENDER_LIST" object="cache"/>,		
			"EBANKING_FORM_ID":"<mba:out name="EBANKING_FORM_ID" object="cache"/>",	
			"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
			"mbParam":"<mba:mbparam/>"	
}
	
