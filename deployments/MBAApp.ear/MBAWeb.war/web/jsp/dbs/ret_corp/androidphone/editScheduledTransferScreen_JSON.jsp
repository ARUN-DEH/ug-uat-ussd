<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
{	
				<mba:cget var="checkSingleRec" name="existingFreqType"/>
				
				<mba:cget var="destinationEntityType" name="DESTINATION_ENTITY_TYPE"/>
				
				<mba:choose>
				<mba:when test="${checkSingleRec eq 'R'}">
						<mba:cget var="transactionsList" name="RecurringTxnListREC"/>
				</mba:when>
				<mba:otherwise>
						<mba:cget var="transactionsList" name="ScheduledTxnListREC"/>
				</mba:otherwise>
				</mba:choose>
				
				<mba:cget var="TxnIndex" name="index"/>
	
				<mba:set var="txnRecord" value="${transactionsList[TxnIndex]}"/>
				
	 			
     "toAccount1":[
     <mba:if test="${destinationEntityType eq 'O' || destinationEntityType eq 'C' }">
     		<mba:forEach items="${toAccountMapEntries}" var="ownAccEntry" varStatus="ownAccEntryCounter">
    				<mba:forEach items="${ownAccEntry.value}" var="ownAccounts" varStatus="ownAccLoop">
				   			 {
				       						"accountNumber":"<mba:out value="${ownAccounts.accountNumber}" entity="ACCOUNTID"/>",
											"accountNickName": "<mba:out value="${ownAccounts.accountNickName}" />",
								       		"accountBalance": "<mba:out value="${cfn:replace(ownAccounts.accountBalance,'|',' ')}"/>",
								       		"subAccountTypeDesc": "<mba:out value="${ownAccounts.subAccountTypeToDescription}"/>",
								       		"txnType":"${ownAccEntry.key}",
											"index":"${ownAccLoop.index}",
											<mba:choose>
											<mba:when test='${ownAccounts.productCategory eq "CCD"}'>
												<mba:set var="toTypeValue" value="C"/>
												<mba:set var="typeValue" value="CC"/>
											</mba:when>
											<mba:otherwise>
												<mba:set var="toTypeValue" value="O"/>
												<mba:set var="typeValue" value="OA"/>
											</mba:otherwise>
											</mba:choose>
											"toType":"${toTypeValue}",
											"toAccountArrayName":"toAccount1",
											"type":"${typeValue}"
											
											<mba:choose>
											<mba:when test='${ownAccounts.productCategory eq "CCD"}'>
											<mba:if test="${txnRecord.destinationDetail eq ownAccounts.accountNickName}">	
												<mba:set var="selectedToAccountNumber" value="${ownAccounts.accountNumber}"/>
												<mba:set var="selectedToAccountIndex" value="${ownAccLoop.index}"/>
												<mba:set var="selectedToAccountArray" value="toAccount1"/>
												<mba:set var="selectedToTxnType" value="${ownAccEntry.key}"/>
												<mba:set var="selectedToType" value="${toTypeValue}"/>
										</mba:if>
										</mba:when>
											<mba:otherwise>
											<mba:if test="${txnRecord.destinationAccountId eq ownAccounts.accountNumber}">	
												<mba:set var="selectedToAccountNumber" value="${ownAccounts.accountNickName}"/>
												<mba:set var="selectedToAccountIndex" value="${ownAccLoop.index}"/>
												<mba:set var="selectedToAccountArray" value="toAccount1"/>
												<mba:set var="selectedToTxnType" value="${ownAccEntry.key}"/>
												<mba:set var="selectedToType" value="${toTypeValue}"/>
										</mba:if>	

											</mba:otherwise>
											</mba:choose>
							}${ownAccLoop.last? '' : ',' }
					</mba:forEach>  
		    </mba:forEach>     
		    </mba:if>  
     ],
     
     
    		
    		"toAccount2":[
    		<mba:if test="${destinationEntityType eq 'S'}">
				<mba:forEach items="${BILLER_LIST_DETAILS}" var="biller" varStatus="billerPosition">
				{
							"accountNickName":"<mba:out value="${biller.billerNickName}" />",
							"accountNumber":"<mba:out value="${biller.billerName}"/>",
							"index":"${billerPosition.index}",
							"txnType":"${txnRecord.transactionType}",
							"toType":"${destinationEntityType}",
							"toAccountArrayName":"toAccount2",
							"type":"BL"
					<mba:if test="${txnRecord.destinationDetail eq biller.billerNickName}">
						<mba:set var="selectedToAccountNumber" value="${biller.billerNickName}"/>
						<mba:set var="selectedToAccountIndex" value="${billerPosition.index}"/>
						<mba:set var="selectedToAccountArray" value="toAccount2"/>
						<mba:set var="selectedToTxnType" value="${txnRecord.transactionType}"/>
						<mba:set var="selectedToType" value="${destinationEntityType}"/>		
				</mba:if>			
				}
				${!billerPosition.last ? ',' : ''}
				</mba:forEach>
				</mba:if>
			],
			
			
			"toAccount3":[
			<mba:if test="${destinationEntityType eq 'P'}">
				<mba:forEach items="${benefVoList}" var="benficiaryDetails" varStatus="benefPosition">
				{
							"accountNickName":"<mba:out value="${benficiaryDetails.beneficiaryNickName}" />",
							"accountNumber":"<mba:out value="${benficiaryDetails.beneficiaryName}"/>",
							"index":"${benefPosition.index}",
							"txnType":"${txnRecord.transactionType}",
							"toType":"${destinationEntityType}",
							"toAccountArrayName":"toAccount3",
							"type":"BN"
				<mba:if test="${txnRecord.destinationDetail eq benficiaryDetails.beneficiaryNickName}">
						<mba:set var="selectedToAccountNumber" value="${benficiaryDetails.beneficiaryNickName}"/>
						<mba:set var="selectedToAccountIndex" value="${benefPosition.index}"/>
						<mba:set var="selectedToAccountArray" value="toAccount3"/>
						<mba:set var="selectedToTxnType" value="${txnRecord.transactionType}"/>
						<mba:set var="selectedToType" value="${destinationEntityType}"/>		
				</mba:if>
				}
				${!benefPosition.last ? ',' : ''}
				</mba:forEach>
				</mba:if>
			],
			
				<mba:if test="${empty selectedToAccountIndex}">
					<mba:set var="selectedToTxnType" value="PMT"/>
				</mba:if>
					
<mba:set var="accountMapEntriesSize" value="${cfn:length(accountMapEntries)}" />
				"fromAccountArrayCount":"${accountMapEntriesSize}",
				"toAccountArrayCount":"3",
				

	<mba:forEach items="${accountMapEntries}" var="fromEntry" varStatus="fromCounter">
				<mba:set var="usedForArrayNamingConvention" value="${fromCounter.index+1}" />
				<mba:set var="fromAccountArrayNames" value="${fromCounter.first ? '' : fromAccountArrayNames},fromAccount${usedForArrayNamingConvention}" />
	"fromAccount${usedForArrayNamingConvention}":[
    	<mba:forEach items="${fromEntry.value}" var="fromAccounts" varStatus="fromLoop">
   			 {
       						"accountNumber":"<mba:out value="${fromAccounts.accountNumber}" entity="ACCOUNTID"/>",
							"accountNickName": "<mba:out value="${fromAccounts.accountNickName}" />",
				       		"accountBalance": "<mba:out value="${cfn:replace(fromAccounts.accountBalance,'|',' ')}"/>",
				       		"subAccountTypeDesc": "<mba:out value="${fromAccounts.subAccountTypeToDescription}"/>",
				       		"txnType":"${fromEntry.key}",
				       		"fromAccountArrayName":"fromAccount${usedForArrayNamingConvention}",
							"index":"${fromLoop.index}"
								<mba:if test="${fromEntry.key eq selectedToTxnType}">	
									<mba:set var="selectedFromAccountArray" value="fromAccount${usedForArrayNamingConvention}"/>
									<mba:set var="selectedFromTxnType" value="${fromEntry.key}"/>	
									<mba:if test="${txnRecord.initiatorsAccountId eq fromAccounts.accountNumber}">	
											<mba:set var="selectedFromAccountNumber" value="${fromAccounts.accountNumber}"/>
											<mba:set var="selectedFromAccountIndex" value="${fromLoop.index}"/>
									</mba:if>		
								</mba:if>			
			}${fromLoop.last?'':','}
    </mba:forEach>
],
</mba:forEach>

  	<mba:set var="length" value="${cfn:length(fromAccountArrayNames)}"/>
  	"fromAccountArrayNames":"${cfn:substring(fromAccountArrayNames, 1, length)}",			
					
"currencyOptions" : [
		<mba:forEach items="${ValueObject5}" var="curr" varStatus="CurrPosition">
	
			{
				"currencyDesc": "<mba:out value="${curr.description}" />",
				"currencyCode": "<mba:out value="${curr.code}" />"
			}${!CurrPosition.last ? ',' : ''}
		</mba:forEach>
					],

	"networkType" : [
		<mba:forEach items="${ValueObject4}" var="nwk" varStatus="nwkPosition">
			{
				"networkTypeDesc": "<mba:out value="${nwk.description}" />",
				"networkTypeCode": "<mba:out value="${nwk.code}" />"
				<mba:if test="${NetworkId eq nwk.code}">	
							<mba:set var="selectedNetworkId" value="${nwk.code}"/>		
				</mba:if>
			}${!nwkPosition.last ? ',' : ''}
	</mba:forEach>
		],	

	"frequencyType" : [
			<mba:forEach items="${ValueObject6}" var="freq" varStatus="freqPosition">
				{
					"frequencyTypeDesc": "<mba:out value="${freq.description}" />",
					"frequencyTypeCode": "<mba:out value="${freq.code}" />"
					<mba:if test="${FrequencyType eq freq.code}">	
							<mba:set var="selectedFrequencyType" value="${freq.code}"/>		
					</mba:if>
				}
			${!freqPosition.last ? ',' : ''}
		</mba:forEach>
	],	
						
		"holidayList" : [
		<mba:forEach items="${ValueObject7}" var="hol" varStatus="holPosition" >
				{
					"holidayDesc": "<mba:out value="${hol.description}" />",
					"holidayCode": "<mba:out value="${hol.code}" />"
					<mba:if test="${HolidayCriteria eq hol.code}">	
							<mba:set var="selectedHolidayCriteria" value="${hol.code}"/>		
					</mba:if>
				}${!holPosition.last ? ',' : ''}
						</mba:forEach>
						],
						
				"selectedDetails":
				{
					"selectedFromAccountNumber":"${selectedFromAccountNumber}",
					"selectedFromAccountIndex":"${selectedFromAccountIndex}",
					"selectedToAccountNumber":"${selectedToAccountNumber}",
					"selectedToAccountIndex":"${selectedToAccountIndex}",
					"selectedTxnCurrency":"<mba:out name="TxnCurrency" object="cache" />",
					"selectedTxnAmount":"<mba:out name="TxnAmount" object="cache" />",
					"selectedNetworkId":"${selectedNetworkId}",
					"selectedFrequencyType":"${selectedFrequencyType}",
					"selectedHolidayCriteria":"${selectedHolidayCriteria}",
					"selectedNoOfInstallments":"<mba:out name="NoOfInstallments" object="cache" />",
					"selectedEveryNdays":"<mba:out name="EveryNdays" object="cache" />",
					"selectedTxnDate":"<mba:out name="TxnDate" object="cache" />",
					"selectedFromAccountArray":"${selectedFromAccountArray}",
					"selectedToAccountArray":"${selectedToAccountArray}",
					"selectedFromTxnType":"${selectedFromTxnType}",
					"selectedToTxnType":"${selectedToTxnType}", 
					<mba:choose>
					<mba:when test="${empty selectedToAccountIndex}">
						<mba:set var="setAdhocFlag" value="true"/>
						"selectedToType":"${txnRecord.destinationEntityType}",
					</mba:when>
					<mba:otherwise>
						<mba:set var="setAdhocFlag" value="false"/>
						"selectedToType":"${selectedToType}",
					</mba:otherwise>
					</mba:choose>
					    "isAdhoc":"${setAdhocFlag}",
					    <mba:if test="${setAdhocFlag eq 'true'}">
							"adhocDetail": {
							"accountNickName":"${txnRecord.destinationDetail}",
							"txnType":"${txnRecord.transactionType}",
							"index":"NA",
							"toType":"${txnRecord.destinationEntityType}",
							<mba:choose>
								<mba:when test="${txnRecord.destinationEntityType eq 'A'}">
									<mba:set var="setAdhocType" value="ABL"/>
								</mba:when>
								<mba:when test="${txnRecord.destinationEntityType eq 'H'}">
									<mba:set var="setAdhocType" value="ABN"/>
								</mba:when>
							</mba:choose>
							"type": "${setAdhocType}"
						},
					</mba:if>
							"notificationList": [
							<mba:if test="${txnRecord.destinationEntityType eq 'H' || txnRecord.destinationEntityType eq 'P'}">
								{
								"notificationChannel":"email",
								"notificationAddress":""
								},
								
								{
								"notificationChannel":"sms",
								"notificationAddress":""
								}
							</mba:if>
							]
						},
										
	"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
	"mbParam":"<mba:mbparam/>"
}