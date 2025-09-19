<%@ include file="CommonInclude.jsp" %>
{

     "nameSize":"<mba:out name="NAME_SIZE" object="cache" />",
	 "userName":"<mba:out name="USER_NAME" object="cache" />",
  "country":<mba:out name="COUNTRY" object="cache"/>,
  
	"incomeList":[						
		            <mba:forEach items="${ValueObject5}" var="income" varStatus="position">
				    <mba:choose>					
				    <mba:when test='${position.last}'>
			        {
				         "income":"<mba:out value="${income.description}" />",
			             "incomeDescriptionCode":"<mba:out value="${income.description}" />|<mba:out value="${income.code}" />"
								
			        }
					
					 </mba:when>
				     <mba:otherwise>
				    {
				         "income":"<mba:out value="${income.description}" />",
			             "incomeDescriptionCode":"<mba:out value="${income.description}" />|<mba:out value="${income.code}" />"
				    },
		             </mba:otherwise>
				     </mba:choose>	
	                 </mba:forEach>
				 ],
				 
				 
	
	"occupationList":[			
	 
					<mba:forEach items="${ValueObject6}" var="occup" varStatus="position">
					<mba:choose>					
				    <mba:when test='${position.last}'>
					    {
				           	"occupation":"<mba:out value="${occup.description}" />",
							"occupationDescriptionCode":"<mba:out value="${occup.description}" />|<mba:out value="${occup.code}" />"
					
					    }
								
				    </mba:when>
				    <mba:otherwise>
                        {
	                        "occupation":"<mba:out value="${occup.description}" />",
							"occupationDescriptionCode":"<mba:out value="${occup.description}" />|<mba:out value="${occup.code}" />"

                        },					
					</mba:otherwise>
				    </mba:choose>	
	                </mba:forEach>		
									
					],			
						
	
	"cardTypeList":[		
					<mba:forEach items="${ValueObject7}" var="ctype" varStatus="position">
					<mba:choose>					
				    <mba:when test='${position.last}'>
					    {
					         "cardType":"<mba:out value="${ctype.description}" />",
							 "cardTypeDescriptionCode":"<mba:out value="${ctype.description}" />| <mba:out value="${ctype.code}" />"
					    }
					</mba:when>
				    <mba:otherwise>
				    	{
					         "cardType":"<mba:out value="${ctype.description}" />",
						     "cardTypeDescriptionCode":"<mba:out value="${ctype.description}" />| <mba:out value="${ctype.code}" />"
					    },
					 			
					</mba:otherwise>
				    </mba:choose>	
	                </mba:forEach>		
				 					
					],	
           "sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
           "mbParam":"<mba:mbparam/>"
	
	
}