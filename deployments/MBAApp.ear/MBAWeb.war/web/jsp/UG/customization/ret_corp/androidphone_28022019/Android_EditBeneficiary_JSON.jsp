<%@ include file="CommonInclude.jsp" %>
{
				<mba:set var="benfDetail" value="${ValueObject3}"/>	
				
				
									"beneficiaryName":"<mba:out value="${benfDetail.benfName}" />",								
									
									"beneficiaryNickName":"<mba:out value="${benfDetail.benfNickName}" />",									
									
									"beneficiaryBankName":"<mba:out value="${benfDetail.bnfBankName}" />",
									
									"beneficiaryRoutingNumber":"<mba:out name="BANK_IDEN" object="cache"/>",
									
									"bankRefNo":"<mba:out name="BNF_BANK_REFNO" object="cache"/>",
									"beneficaryCountry":"<mba:out name="BNF_BANK_COUNTRY" object="cache"/>",
									"benfUniqueCode":"<mba:out name="BNF_UNIQUE_CODE" object="cache"/>",
									"benfNetwork":"<mba:out name="NETWORK_ID" object="cache"/>",
									
									
											"countryList":[
<mba:forEach items="${COUNTRY_LIST}" var="cocd" varStatus="position">
<mba:choose>
<mba:when test='${position.last}'>
{
"countryDesc":"<mba:out value="${cocd.description}" />",

	"countryCode":"<mba:out value="${cocd.code}" />"
			}
</mba:when>
<mba:otherwise>
{
	"countryDesc":"<mba:out value="${cocd.description}" />",

	"countryCode":"<mba:out value="${cocd.code}" />"
	},
	</mba:otherwise>
			</mba:choose>
		</mba:forEach>
	],
									"beneficiaryAccountNo":"<mba:out value="${benfDetail.benfAccountNo}"/>",
									"beneficarycity":"<mba:out name="BNF_BANK_CITY" object="cache"/>",
									"beneficarybranch":"<mba:out value="${benfDetail.bnfBankName}"/>",
									
									<mba:choose>
										<mba:when test="${benfDetail.bnfBankNetworkType ne 'null' && !benfDetail.bnfBankNetworkType eq 'WIB' }">
									
											<mba:set var="networkType" value="${benfDetail.bnfBankNetworkType}"></mba:set>
											
													<mba:forEach items="${ValueObject5}" var="cocd" varStatus="position">
												<mba:choose>
														<mba:when test='${cocd.code eq BNF_ACCOUNT_TYPE}'>
															<mba:set var="accountType" value="${cocd.description}"></mba:set>
														</mba:when>
														<mba:otherwise>
															<mba:set var="accountType" value="${BNF_ACCOUNT_TYPE}"></mba:set>
														</mba:otherwise>
												</mba:choose>
										</mba:forEach>
									
										</mba:when>
										<mba:otherwise>
												<mba:set var="networkType" value=""></mba:set>
												<mba:set var="accountType" value=""></mba:set>
										</mba:otherwise>
									
									</mba:choose>
									
									"beneficiaryNetworkType":"<mba:out value="${networkType}" />",
									
									"beneficiaryAccountType":"<mba:out value="${accountType}" />"
									


<mba:if test="${USERTYPE eq '2'}">

	<mba:set var="accesstype" value="${benfDetail.benfAccessType}"></mba:set>
								    ,"accessType":[
									<mba:forEach items="${ACCESSTYPE}" var="cocd"
		varStatus="position">
		<mba:choose>
			<mba:when test='${position.last}'>
			{
			"accessTypeDesc":"<mba:out value="${cocd.description}" />",
			"accessTypeCode":"<mba:out value="${cocd.code}" />",
			<mba:choose>
					<mba:when test="${cocd.code eq accesstype}">
			"userSelected":"1"
			</mba:when>
					<mba:otherwise>
			"userSelected":"0"
			</mba:otherwise>
				</mba:choose>
			}
			</mba:when>
			<mba:otherwise>
				{
					"accessTypeDesc":"<mba:out value="${cocd.description}" />",
					"accessTypeCode":"<mba:out value="${cocd.code}" />",
					<mba:choose>
					<mba:when test="${cocd.code eq accesstype}">
			"userSelected":"1"
			</mba:when>
					<mba:otherwise>
			"userSelected":"0"
			</mba:otherwise>
				</mba:choose>
				},
														
					</mba:otherwise>								
		</mba:choose>

	</mba:forEach>
	] 
</mba:if>


				
									<mba:choose>
									<mba:when test="${benfDetail.ntfChannel1 eq 'SMS'}">
									,"notificationChannel1":"sms"
									</mba:when>
									</mba:choose>
									
									<mba:choose>
									<mba:when test="${benfDetail.ntfChannel1 eq 'Email'}">
								,"notificationChannel1":"email"
									</mba:when>
									</mba:choose>
									
									<mba:choose>
									<mba:when test="${benfDetail.ntfChannel1 eq 'Fax'}">
									,"notificationChannel1":"fax"
									</mba:when>
									</mba:choose>
									
									,"notificationChannel1Address":"<mba:out value="${benfDetail.ntfAddress1}" />"					
									
									<mba:choose>
									<mba:when test="${benfDetail.ntfChannel2 eq 'SMS'}">
									,"notificationChannel2":"sms"
									</mba:when>
									</mba:choose>
									
									<mba:choose>
									<mba:when test="${benfDetail.ntfChannel2 eq 'Email'}">
									,"notificationChannel2":"email"
									</mba:when>
									</mba:choose>
									
									<mba:choose>
									<mba:when test="${benfDetail.ntfChannel2 eq 'Fax'}">
									,"notificationChannel2":"fax"
									</mba:when>
									</mba:choose>
									,"notificationChannel2Address":"<mba:out value="${benfDetail.ntfAddress2}" />"
																										
,"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
"mbParam": "<mba:mbparam />"	
				
}