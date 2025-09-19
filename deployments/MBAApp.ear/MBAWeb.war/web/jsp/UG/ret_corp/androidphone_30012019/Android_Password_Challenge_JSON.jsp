<%@ taglib prefix="mba"  uri="/mba.tld"  %> 
<%@ include file="CommonInclude.jsp" %>
	{
	
	"action":"PASSWORD_CHALLENGE",
	  "actionDetails": [
        {
            "params": {
						"isUserIdUpdated":"<mba:out name="isUserIdUpdated" object="cache"/>",
						"message":"<mba:out name="message" object="cache"/>"
						},
            "type": ""
            }
          ],
	"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
	"mbParam": "<mba:mbparam />"
	}
