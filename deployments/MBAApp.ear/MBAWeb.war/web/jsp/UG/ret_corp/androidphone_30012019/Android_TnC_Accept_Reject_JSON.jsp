<%@ taglib prefix="mba"  uri="/mba.tld"  %> 
<%@ include file="CommonInclude.jsp" %>
	{
	
	 "action":"TERMS_AND_CONDITIONS",
	  "actionDetails": [
        {
            "params": {
	
						"TermsAndConditionsContent": "${TnC}"
						},
            "type": ""
            }
          ],
	"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
	"mbParam": "<mba:mbparam />"
	}