<%@include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
{
		
	     <mba:choose>
		        <mba:when test="${cm.cache['NO_MAILS'] eq 'Y'}">
				        "noMailsMsg":"No mails found in the Broadcast Mails />",
		        </mba:when>
		
		        <mba:otherwise>
			
           "broadcastList":[		
				<mba:forEach items="${cm.cache['BROADCAST_LIST']}" var="mail"  varStatus="position">
				 <mba:choose>					
				  <mba:when test='${position.last}'>
	              {
					"mailSubject":"<mba:out value="${mail.mailSubject}"/>",
					"mailDate":"<mba:out value="${mail.mailDate}"/>",
					"mBoxId":"<mba:out value="${mail.mboxID}"/>",
					"mailStatus":"<mba:out value="${mail.mailStatus}"/>"	
					}
					 </mba:when>
					  <mba:otherwise>
					   {	
					  "mailSubject":"<mba:out value="${mail.mailSubject}"/>",
					   "mailDate":"<mba:out value="${mail.mailDate}"/>",
					   "mBoxId":"<mba:out value="${mail.mboxID}"/>",
					   "mailStatus":"<mba:out value="${mail.mailStatus}"/>"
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