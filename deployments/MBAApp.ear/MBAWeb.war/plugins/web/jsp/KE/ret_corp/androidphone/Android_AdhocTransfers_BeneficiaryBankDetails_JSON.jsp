<%@ include file="CommonInclude.jsp" %>

{

"bankDetails":[

						<mba:forEach items="${ValueObject10}" var="bankDetailsArray" varStatus="position"> 
						<mba:choose>
			<mba:when test='${position.last}'>
			{
						"bankName":"<mba:out value="${bankDetailsArray}"/>",
						"bankIndex":"<mba:out value="${position.index}"/>"

			}
			</mba:when>
				<mba:otherwise>
				{
								"bankName":"<mba:out value="${bankDetailsArray}"/>",
                              					"bankIndex":"<mba:out value="${position.index}"/>"
				},
								
								</mba:otherwise>
</mba:choose>
							</mba:forEach>
							],

		"currencyList":[

					   <mba:forEach items="${ValueObject4}" var="cocd" varStatus="position">
					   
					   <mba:choose>
			<mba:when test='${position.last}'>
			{
						"currencyDesc":"<mba:out value="${cocd.description}"/>",
                             "currencyCode":"<mba:out value="${cocd.code}"/>"
			
			}
			</mba:when>
				<mba:otherwise>
				{
					"currencyDesc":"<mba:out value="${cocd.description}"/>",
                             "currencyCode":"<mba:out value="${cocd.code}"/>"
  
				},
								
								</mba:otherwise>
</mba:choose>
						
                          
					
						</mba:forEach>
						],
						
						
						
						"frequencyType" : [
			<mba:forEach items="${ValueObject5}" var="cocd" varStatus="position">
			<mba:choose>
				<mba:when test='${position.first}'>
			{
									
							"frequencyTypeDesc": "One Time",
							"frequencyTypeCode": "O"
			}
			</mba:when>
				<mba:otherwise>
				{
										
							"frequencyTypeDesc": "<mba:out value="${cocd.description}" />",
							"frequencyTypeCode": "<mba:out value="${cocd.code}" />"
				}
			</mba:otherwise>
			${!position.last ? ',' : ''}
			</mba:choose>
			</mba:forEach>
			],
			
			"holidayList" : [
			<mba:choose>
			<mba:forEach items="${ValueObject6}" var="cocd" varStatus="position" >
			{
				"holidayDesc": "<mba:out value="${cocd.description}" />",
				"holidayCode": "<mba:out value="${cocd.code}" />"
			}${!position.last ? ',' : ''}
			</mba:forEach>
			</mba:choose>
			],
									
						
						
						"notificationDetailsList":<mba:out value="${notifyChannels}"/>,

"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
"mbParam": "<mba:mbparam />"
}