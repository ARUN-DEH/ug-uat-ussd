<%@ include file="CommonInclude.jsp" %>
{

				"accountId":"<mba:out name="ACCOUNT_ID" object="cache" entity="ACCOUNTID" />",
                "chequeNumber":"<mba:out name="CHEQUE_NUMBER" object="cache"  />",
			"chequeFrontImage":"${CH_IMAGE}",
			
			
			"chequeBackImage" :"",
			 "chequeStatus":"<mba:out name="CHEQUE_STATUS" object="cache"  />",
			"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
			"mbParam":"<mba:mbparam/>"
}