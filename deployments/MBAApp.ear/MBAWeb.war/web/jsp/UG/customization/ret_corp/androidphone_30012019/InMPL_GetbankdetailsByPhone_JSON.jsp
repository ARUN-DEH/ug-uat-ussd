<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions" %>
{	
  		
    		"bankdetails":[{
    		"name":"<mba:out name="benfName" object="cache"/>",
    		"linkedbanks":[
	    		{
   					"bankdetails":"SKIP",
					"bankid":"SKIP",
					"index":"SKIP"
	    		},
				<mba:forEach items="${CUSTOMSENDMONEYTOPHONELOOKUPREC}" var="bankListDetails" varStatus="bankPosition">
				{
							"bankdetails":"<mba:out value="${bankListDetails.key} - ${bankListDetails.value}" />",
							"bankid":"<mba:out value="${bankListDetails.key}"/>",
							"index":"${bankPosition.index}"
				}
				${!bankPosition.last ? ',' : ''}
				</mba:forEach>
			]}],
	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}