<%@include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
{

	
		             <mba:choose>
		             <mba:when test="${cm.cache['NO_MAILS'] eq 'Y'}">
					 "noMailsMsg":"No mails found in the Sent Mails",
						
		             </mba:when>
		             <mba:otherwise>
	             
		
		
	"sentList":[
			          <mba:forEach items="${cm.cache['SENT_LIST']}" var="mail" varStatus="position">
	                  <mba:set var="unread" value="U"></mba:set>
	                  <mba:choose>					
				      <mba:when test='${position.last}'>
	                  {
				
			                   	"mboxId":"<mba:out value="${mail.mboxID}" />", 
								"toId":"<mba:out value="${mail.toID}"/>", 
								"mailStatus":"<mba:out value="${mail.mailStatus}" />", 
								"mailSubject":"<mba:out value="${mail.mailSubject}"/>",  
								"mailDate":"<mba:out value="${mail.mailDate}"/>"
						}
						</mba:when>
				     <mba:otherwise>
				     {
				                "mboxId":"<mba:out value="${mail.mboxID}" />", 
								"toId":"<mba:out value="${mail.toID}"/>", 
								"mailStatus":"<mba:out value="${mail.mailStatus}" />", 
								"mailSubject":"<mba:out value="${mail.mailSubject}"/>",  
								"mailDate":"<mba:out value="${mail.mailDate}"/>"
				     },
				     
				     </mba:otherwise>
				     </mba:choose>
	            	  </mba:forEach>
					],  
			   
		             </mba:otherwise>
	                 </mba:choose>

	
	          "sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
            	"mbParam":"<mba:mbparam/>"
	
	
}
