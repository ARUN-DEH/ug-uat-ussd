<%@ taglib prefix="mba"  uri="/mba.tld"  %> 
<%@ include file="CommonInclude.jsp" %>
<mba:fpmtc property="regenerateOTPTimeoutInSeconds" fileName="mBanking.properties"/>
	{
	
	 "action":"SMS_OTP",
	  "actionDetails": [
        {
            "params": {
	
						"regenerateOTPTimeoutInSeconds":<mba:out name="regenerateOTPTimeoutInSeconds" object="cache"/>,
						"SMSOTP":"<mba:out name="SMS_ON_SCREEN" object="cache"/>"
						},
            "type": ""
            }
          ],
	"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
	"mbParam": "<mba:mbparam />"
	}