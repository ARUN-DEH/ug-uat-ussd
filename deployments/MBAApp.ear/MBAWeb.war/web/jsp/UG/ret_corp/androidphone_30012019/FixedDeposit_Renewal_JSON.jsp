<%@ include file="CommonInclude.jsp" %>
{

<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<mba:set var="ACCIDX" value="${cm.cache['ACC_IDX']}"/>

"depositAccountsList":[	
												
					<mba:forEach items="${ValueObject2}" var="accounts" varStatus="position">
					<mba:choose>					
				    <mba:when test='${position.last}'>	
					     {
					         "accountId":"<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
					         "accountIdValue":"<mba:out value="${accounts.accountNumber}"/>",
					         "balance":"<mba:out value="${accounts.accountBalance}"/>"
					     }
				    </mba:when>
				    <mba:otherwise>
				         {
					         "accountId":"<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
					         "accountIdValue":"<mba:out value="${accounts.accountNumber}"/>",
					         "balance":"<mba:out value="${accounts.accountBalance}"/>"
					     },
					</mba:otherwise>
				    </mba:choose>	
					</mba:forEach> 
				],
							
						
	
	
"renewalList":[						
					<mba:forEach items="${ValueObject4}" var="Renewal" varStatus="position"> 
					<mba:choose>					
				    <mba:when test='${position.last}'>	
					     {
					         "renewalDescription":"<mba:out value="${Renewal.description}"/>",
					         "renewalCode":"<mba:out value="${Renewal.code}"/>"
					     }
					</mba:when>
				    <mba:otherwise>
					     {
					         "renewalDescription":"<mba:out value="${Renewal.description}"/>",
					         "renewalCode":"<mba:out value="${Renewal.code}"/>"
					     },	
					</mba:otherwise>
				    </mba:choose>	
			        </mba:forEach>
			  ],
					
	

						
			

"accountsList":[	
					
				<mba:forEach items="${ValueObject1}" var="accounts" varStatus="rowCount">
				<mba:choose>					
				<mba:when test='${rowCount.last}'>	
			        	{
				             "accountId":"<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
				             "accountIdValue":"<mba:out value="${accounts.accountNumber}"/>"
				        }
				</mba:when>
			    <mba:otherwise>
				        {
				             "accountId":"<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
			                 "accountIdValue":"<mba:out value="${accounts.accountNumber}"/>"
				        },
				</mba:otherwise>
				</mba:choose>
				</mba:forEach>
				],
			
	"InstructionType":[		
				<mba:forEach items="${ValueObject7}" var="instType" varStatus="position">
				<mba:choose>					
				<mba:when test='${position.last}'>	
                        {
                             "Content":"<mba:out value="${instType.description}" />",
							 "Value":"<mba:out value="${instType.code}"/>"
                        }				
				</mba:when>
			    <mba:otherwise>	
				        {
                             "Content":"<mba:out value="${instType.description}" />",
							 "Value":"<mba:out value="${instType.code}"/>"
                        },	

				</mba:otherwise>
				</mba:choose>
			    </mba:forEach>
		  ],
		 	
			

										
"inflow":[		
				<mba:forEach items="${ValueObject5}" var="inflow" varStatus="position">
				<mba:choose>					
				<mba:when test='${position.last}'>	
                        {
                             "inflowDescription":"<mba:out value="${inflow.description}" />",
							 "inflowCode":"<mba:out value="${inflow.code}"/>"
                        }				
				</mba:when>
			    <mba:otherwise>	
				        {
                             "inflowDescription":"<mba:out value="${inflow.description}" />",
							 "inflowCode":"<mba:out value="${inflow.code}"/>"
                        },	

				</mba:otherwise>
				</mba:choose>
			    </mba:forEach>
		  ],
		  
		  
"outflow":[								
				<mba:forEach items="${ValueObject6}" var="outflow" varStatus="position">
				<mba:choose>					
				<mba:when test='${position.last}'>		
                         { 
                            "outFlowDescription":"<mba:out value="${outflow.description}" />",
							"outFlowCode":"<mba:out value="${outflow.code}"/>"
                         }	
				</mba:when>
			    <mba:otherwise>
					{ 
                            "outFlowDescription":"<mba:out value="${outflow.description}" />",
							"outFlowCode":"<mba:out value="${outflow.code}"/>"
                    },				
				</mba:otherwise>
				</mba:choose>		
			    </mba:forEach>
],
								
    "sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"

}