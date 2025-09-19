<%@include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
{
<mba:choose>
		<mba:when test="${cm.cache['NO_MAILS'] eq 'Y'}">
		 "noMailsMsg":" ",
		</mba:when>
	<mba:otherwise>

	
"inboxMailList":[		
	
	             <mba:forEach items="${cm.cache['INBOX_LIST']}" var="mail" varStatus="position">
	             <mba:set var="unread" value="U"></mba:set>
	              <mba:choose>					
				  <mba:when test='${position.last}'>
	{
	                            "mBoxId":"<mba:out value="${mail.mboxID}"/>",
								"fromId":"<mba:out value="${mail.fromID}"/>",
								"mailStatus":"<mba:out value="${mail.mailStatus}"/>",
								"mailSubject":"<mba:out value="${mail.mailSubject}"/>",
								"mailDate":"<mba:out value="${mail.mailDate}"/>"
    }		
    </mba:when>
	 <mba:otherwise>	
	 {
	                            "mBoxId":"<mba:out value="${mail.mboxID}"/>",
								"fromId":"<mba:out value="${mail.fromID}"/>",
								"mailStatus":"<mba:out value="${mail.mailStatus}"/>",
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
