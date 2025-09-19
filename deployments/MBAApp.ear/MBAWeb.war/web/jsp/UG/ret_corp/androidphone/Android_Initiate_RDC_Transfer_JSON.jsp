<%@ include file="CommonInclude.jsp" %>

{
	
	<mba:choose>
	<mba:when test="${empty(ERROR_MESSAGE)}">
	
	"accountsList" : [
						

					<mba:forEach items="${ValueObject1}" var="accounts" varStatus="position">
				
						<mba:choose>
			<mba:when test='${position.last}'>
			{
						"accountNumber": "<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
						"accountNickName": "<mba:out value="${accounts.accountNickName}"/>",
				       	"accountIndex": "<mba:out value="${position.index}"/>"
			}
			</mba:when>
				<mba:otherwise>
					{
					
				        "accountNumber": "<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
						"accountNickName": "<mba:out value="${accounts.accountNickName}"/>",
				       	"accountIndex": "<mba:out value="${position.index}"/>"
				       	
				       	},
		</mba:otherwise>
</mba:choose>
					</mba:forEach>

					],
		
"currencyList" : [
<mba:forEach items="${CRN}" var="cocd" varStatus="position">

						
							<mba:choose>
			<mba:when test='${position.last}'>
			{
									
							"currencyDesc": "<mba:out value="${cocd.description}" />",
							"currencyCode": "<mba:out value="${cocd.code}" />"
			}
			</mba:when>
				<mba:otherwise>
				{
										
							"currencyDesc": "<mba:out value="${cocd.description}" />",
							"currencyCode": "<mba:out value="${cocd.code}" />"
							},
									</mba:otherwise>
							</mba:choose>
						</mba:forEach>
						],
		
	



					<mba:choose>
						<mba:when test="${BUILD_TYPE eq 'OTP'}">
							
						</mba:when>
            			<mba:otherwise>
            				
            			</mba:otherwise>
           	 		</mba:choose>

	
							
	
				</mba:when>
				<mba:otherwise>
				
									"errorMessage":"${ERROR_MESSAGE}",
								
				</mba:otherwise>
				</mba:choose>


	
	<mba:fpmtc property="IMG_URL" fileName="mBanking.properties"/>
	
"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
"mbParam": "<mba:mbparam />"
	
		}