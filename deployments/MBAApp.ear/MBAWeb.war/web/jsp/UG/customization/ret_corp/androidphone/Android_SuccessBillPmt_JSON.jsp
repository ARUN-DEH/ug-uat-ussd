<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
{
    <mba:cget var="hostRefNum" name="HOST_REF_NUM"/>
    <mba:choose>
      <mba:when test="${hostRefNum ne ''}">
         "billerPayResponse":"<mba:out name="MESSAGE_DESCRIPTION" object="cache"/>. Host Ref / Token : ${hostRefNum}",
	  </mba:when>
	  <mba:otherwise>
	     "billerPayResponse":"<mba:out name="MESSAGE_DESCRIPTION" object="cache"/>",
	  </mba:otherwise>
	</mba:choose>
	"status":"<mba:out name="status" object="cache"/>",	
	"hostRefNum":"<mba:out name="HOST_REF_NUM" object="cache"/>",
	"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
	"mbParam": "<mba:mbparam />"
 }
