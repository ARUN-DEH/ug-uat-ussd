<%@ include file="CommonInclude.jsp" %>
{

	<mba:choose>
	<mba:when test="${empty(SelfAuditObject1)}">
	<Display>
		"noActivities": "No Activities performed",
	</Display>
	</mba:when>
	<mba:otherwise>
	
	
"selfAuditList":[
	
	            <mba:forEach items="${SelfAuditObject1}" var="selfaudit" varStatus="position1">
	            
				 <mba:choose>					
				 <mba:when test='${position1.last}'>
				 
				 
				 <mba:forEach items="${selfaudit.value}" var="selfauditrecord" varStatus="position">
				 <mba:choose>					
				 <mba:when test='${position.last}'>
				 {
				  "date": "<mba:out value="${selfaudit.key}"/>",
				  "selfAuditRecordTime":"<mba:out value="${selfauditrecord.actTime}"/>",
				  "selfAuditRecordDesc":"<mba:out value="${selfauditrecord.actDesc}"/>",
				  "selfAuditData":"<mba:out value="${selfauditrecord.recData}"/>",
				   "selfAuditChannel":"<mba:out value="${selfauditrecord.accessChannelList}"/>",
				   "selfAuditReferenceId":"<mba:out value="${selfauditrecord.referenceIdList}"/>"
				
				 }
				 </mba:when>
				<mba:otherwise>
				 {
				  "date": "<mba:out value="${selfaudit.key}"/>",
				  "selfAuditRecordTime":"<mba:out value="${selfauditrecord.actTime}"/>",
				  "selfAuditRecordDesc":"<mba:out value="${selfauditrecord.actDesc}"/>",
				  "selfAuditData":"<mba:out value="${selfauditrecord.recData}"/>",
				  "selfAuditChannel":"<mba:out value="${selfauditrecord.accessChannelList}"/>",
				  "selfAuditReferenceId":"<mba:out value="${selfauditrecord.referenceIdList}"/>"
			
				 },
				 
				 
				 </mba:otherwise>
				 </mba:choose>
	             </mba:forEach>	
	             
	              </mba:when>
				 <mba:otherwise>
				 
				   
				 <mba:forEach items="${selfaudit.value}" var="selfauditrecord" varStatus="position">
				 <mba:choose>					
				 <mba:when test='${position.last}'>
				 {
				  "date": "<mba:out value="${selfaudit.key}"/>",
				  "selfAuditRecordTime":"<mba:out value="${selfauditrecord.actTime}"/>",
				  "selfAuditRecordDesc":"<mba:out value="${selfauditrecord.actDesc}"/>",
				  "selfAuditData":"<mba:out value="${selfauditrecord.recData}"/>",
				   "selfAuditChannel":"<mba:out value="${selfauditrecord.accessChannelList}"/>",
				   "selfAuditReferenceId":"<mba:out value="${selfauditrecord.referenceIdList}"/>"
				
				 }
				 </mba:when>
				<mba:otherwise>
				 {
				  "date": "<mba:out value="${selfaudit.key}"/>",
				  "selfAuditRecordTime":"<mba:out value="${selfauditrecord.actTime}"/>",
				  "selfAuditRecordDesc":"<mba:out value="${selfauditrecord.actDesc}"/>",
				  "selfAuditData":"<mba:out value="${selfauditrecord.recData}"/>",
				   "selfAuditChannel":"<mba:out value="${selfauditrecord.accessChannelList}"/>",
				   "selfAuditReferenceId":"<mba:out value="${selfauditrecord.referenceIdList}"/>"
			
				 },
				 
				 
				 </mba:otherwise>
				 </mba:choose>
	             </mba:forEach>	
	             ,
	             </mba:otherwise>
	           
				 </mba:choose>
	             </mba:forEach>
				
			
				  
				  ],
				   </mba:otherwise>
				 </mba:choose>
	         
             				 
                 
				
	
				
		"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	    "mbParam":"<mba:mbparam/>"	
}