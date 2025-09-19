<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
{

   <mba:cget var="hostRefNum" name="HOST_REF_NUM"/>
    <mba:choose>
      <mba:when test="${hostRefNum ne ''}">
         "billerPayResponse":"${ValueObject7}, Host Ref / Token : ${hostRefNum}",
	  </mba:when>
	  <mba:otherwise>
	     "billerPayResponse":"${ValueObject7}",
	  </mba:otherwise>
	</mba:choose>
	

"status":"${status}",
"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
"mbParam": "<mba:mbparam />"
}


	