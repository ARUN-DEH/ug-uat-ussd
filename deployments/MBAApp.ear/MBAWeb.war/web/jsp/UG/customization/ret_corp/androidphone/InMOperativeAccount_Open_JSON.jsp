<%@ include file="CommonInclude.jsp"%>
{
			<mba:cget name="USERCHOSENCURRENCY" var="USERCHOSENCURRENCY" />
			<mba:set value="${PRIMARY_ACCOUNTID}" var="PRIMARY_ACCOUNTID" scope="session"></mba:set>
			
	

	"accountsList" : [
	<mba:forEach items="${ValueObject1}" var="accountsVariable" varStatus="accountsPosition">
	 <c:if test="${accountsVariable.productCategory ne 'CAL17' && accountsVariable.productCategory ne 'SBL02'}"> 
			{
			
				"accountId":"<mba:out value="${accountsPosition.index}"  />",
				"accountNumber":"<mba:out value="${accountsVariable.accountNumber}" entity="ACCOUNTID" />",
				"accountNickName": "<mba:out value="${accountsVariable.accountNickName}"  />",				
				<mba:choose>
					<mba:when test="${not empty PRIMARY_ACCOUNTID && accountsVariable.accountNumber  eq PRIMARY_ACCOUNTID}">
						"selected":"true",
					</mba:when>
					<mba:otherwise>
						"selected":"false",
					</mba:otherwise>
				</mba:choose>
				"accountBalance":"<mba:out value="${accountsVariable.accountBalance}" />"
				 
			}${accountsPosition.last?'':',' }
			</c:if>
		</mba:forEach>

			],

	
		
"productTypeList" : [
        <mba:forEach items="${PRODUCT_TYPE_COCD}" var="productType" varStatus="productTypePosition">
         {
             "productTypeName": "<mba:out value="${productType.description}" />",
             "productTypeId": "<mba:out value="${productType.code}" />"
         }${!productTypePosition.last ? ',' : ''}
          </mba:forEach>		  
    	],


	"countryList" : [
	<mba:forEach items="${ValueObject6}" var="variable" varStatus="position">
			{
				"countryCode":"<mba:out value="${variable.code}"  />",
				<mba:choose>
					<mba:when test="${not empty COUNTRY && variable.code  eq COUNTRY}">
						"selected":"true",
					</mba:when>
					<mba:otherwise>
						"selected":"false",
					</mba:otherwise>
				</mba:choose>
				"countryName":"<mba:out value="${variable.description}" />"
			}${position.last?'':',' }
		</mba:forEach>
			],

	"userName":"${USERNAME}",
	"userAddress":"${USERADDRESS}",
	"city":"${CITY}",
	"emailid":"${EMAIL_ID}",
	"mobilenumber":"${PHONENUMBER}",
	
	
	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}