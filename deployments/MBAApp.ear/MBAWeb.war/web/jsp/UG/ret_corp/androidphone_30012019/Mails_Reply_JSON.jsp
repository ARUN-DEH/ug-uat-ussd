<%@include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
{

"toList":[							
	                <mba:forEach items="${cm.cache['TO_LIST']}" var="cocd" varStatus="position">
	                <mba:choose>					
				    <mba:when test='${position.last}'>
						{
					      "description":"<mba:out value="${cocd.description}"/>",
					      "code":"<mba:out value="${cocd.code}"/>"
                         
						}
						</mba:when>
				     <mba:otherwise>
				     {
					      "description":"<mba:out value="${cocd.description}"/>",
					      "code":"<mba:out value="${cocd.code}"/>"
                         
					 },
					 </mba:otherwise>
				     </mba:choose>
					</mba:forEach>
					],

	<mba:set var="mailDetail" value="${cm.cache['MAIL_DETAIL']}"/>
	
	       
					"mailSubjectRe":"<mba:out value="${mailDetail.mailViewSubject}" />",
					"fromIdView":"<mba:out value="${mailDetail.toID_Display}" />",
					"fromId":"<mba:out value="${mailDetail.mail.fromID}" />",
					"mailDate":"<mba:out value="${mailDetail.mail.mailDate}" />",
                    "mailSubject":"<mba:out value="${mailDetail.mail.mailSubject}" />",
                    "mailBody":"<mba:out value="${mailDetail.mailBody}" />",
	                "folderId":"<mba:out value="${mailDetail.mail.folderIDS}" />",
	                "toIdView":"<mba:out value="${mailDetail.fromID_Display}" />",
	               
	            <mba:set var="fromId" value="${mailDetail.mail.fromID}"></mba:set>
	            <mba:if test="${fn:contains(fromId, '.')}">
	             "fromIdValue":"${fn:trim(fn:split(fromId,'.')[1])}",
	             </mba:if>
		
		
	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
	
}
	
	