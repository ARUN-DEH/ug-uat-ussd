<%@ taglib prefix="mba"  uri="/mba.tld"  %> 
<%@ include file="CommonInclude.jsp" %>
	{
	
	 "action":"RSA_SECURE_ID",
	  "actionDetails:": [
        {
            "params": {
	
			"RSASecureIDMessage":"Enter the secure ID"
						},
            "type": ""
            }
          ],
	"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
	"mbParam": "<mba:mbparam />"
	}