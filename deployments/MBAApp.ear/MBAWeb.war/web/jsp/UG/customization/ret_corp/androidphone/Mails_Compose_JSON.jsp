<%@include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>


{			
		
	"toList":<mba:out name="TO_LIST_RO_GROUP" object="cache"/>,			
	"subjectList":[							
	                <mba:forEach items="${cm.cache['SUBJECT_LIST']}" var="cocd" varStatus="position">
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
					 
					"mailDate":"<mba:out name="DATE_DISPLAY" object="cache"/>",
					"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
                    "mbParam":"<mba:mbparam/>"
	
	}