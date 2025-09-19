<%@ include file="CommonInclude.jsp" %>
{
	"operativeAccountOpeningResponse":"<mba:out name="SUCCESS_MESSAGE" object="cache" />",
	<mba:choose>
	<mba:when test="${not empty NEWACCOUNTID}" >
		"newAccountNumber":"<mba:out name="NEWACCOUNTID" object="cache" />",
	</mba:when>
	<mba:otherwise>
	"newAccountNumber":"",
	</mba:otherwise>
	</mba:choose>
	
	"responseStatus":"<mba:out value="${RESPONSE_STATUS}"/>",
	"processDate":"<mba:out name="PROCESS_DATE" object="cache" />",
	"minOpeningAmount":"<mba:out name="USERENTEREDAMOUNT" object="cache" />",
	"currency":"<mba:out name="USERCHOSENCURRENCYDESC" object="cache" />",
	"accountNumber":"<mba:out name="USERCHOSENACCID" object="cache" entity="ACCOUNTID" />",
	"accountNickName":"<mba:out name="USERCHOSENACCNTNICKNAME" object="cache" />",
	"branchName":"<mba:out name="OPERATIVEBRANCHDESC" object="cache" />",
	"userAddress":"<mba:out name="ADDRESS" object="cache" />",
	"productType":"<mba:out name="PRODUCT_TYPE" object="cache" />",
	

	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}