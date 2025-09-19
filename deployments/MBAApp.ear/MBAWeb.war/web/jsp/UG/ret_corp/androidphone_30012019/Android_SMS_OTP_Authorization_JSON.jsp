<%@ taglib prefix="mba"  uri="/mba.tld"  %> 
<%@ include file="CommonInclude.jsp" %>
<mba:fpmtc property="regenerateOTPTimeoutInSeconds" fileName="mBanking.properties"/>
	
	
	 "authorization_action":"SMS_OTP",
	  "actionDetails": [
        {
            "params": {
	
						"regenerateOTPTimeoutInSeconds":<mba:out name="regenerateOTPTimeoutInSeconds" object="cache"/>,
						"SMSOTPMessage":"<mba:out name="SMS_ON_SCREEN" object="cache"/>"
						},
            "type": ""
            }
          ],
	