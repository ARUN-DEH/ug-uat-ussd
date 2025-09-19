<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
{

<mba:cget var="txnType" name="TXN_TYPE"/>
	<mba:cget var="debitIndex" name="DEBIT_ACCOUNT"/>
	<mba:cget var="creditIndex" name="CREDIT_ACCOUNT"/>
	<mba:cget var="toType" name="toType"/>
	
	<mba:if test='${txnType ne "null" }'>
				<mba:set value="${accountMapEntries[txnType]}" var="fromAccountVO" />
	</mba:if>			
	
	<mba:choose>
	<mba:when test='${toType eq "O" || toType eq "C"}'>
			<mba:set value="${toAccountMapEntries[txnType]}" var="toAccountVO" />
			<mba:set var="creditRecord" value="${toAccountVO[creditIndex]}"/>
			"toAccount":"<mba:out value="${creditRecord.accountNickName}"/>",
	</mba:when>
	<mba:when test='${toType eq "S" }'>
			<mba:cget var="toAccountVO" name="BILLER_LIST_DETAILS"/>
			<mba:set var="creditRecord" value="${toAccountVO[creditIndex]}"/>
			"toAccount":"<mba:out value="${creditRecord.billerNickName}"/>",
	</mba:when>
	<mba:when test='${toType eq "P" }'>
			<mba:cget var="toAccountVO" name="benefVoList"/>
			<mba:set var="creditRecord" value="${toAccountVO[creditIndex]}"/>
			"toAccount":"<mba:out value="${creditRecord.beneficiaryNickName}"/>",
	</mba:when>
	<mba:otherwise>
			<mba:cget var="toAccountDetail" name="DESTINATON_NICKNAME"/>
			"toAccount":"<mba:out value="${toAccountDetail}"/>",
	</mba:otherwise>
	</mba:choose>
	
	<mba:set var="debitRecord" value="${fromAccountVO[debitIndex]}"/>
	
					"fromAccount":"<mba:out value="${debitRecord.accountNumber}" entity="ACCOUNTID"/>",
										
					"entryAmount":"<mba:out name="ENTRY_AMT" object="cache" />",
					
					"txnCurrency":"<mba:out name="TXN_CRN" object="cache" />",
										
					<mba:cget var="date" name="TXN_DATE_day"/>
					
					<mba:cget var="month" name="TXN_DATE_month"/>
					
					<mba:cget var="year" name="TXN_DATE_year"/>
					
					<mba:set var="txnDate" value="${date}${month}${year}" />
					
					<mba:set var="existingFormat" value="ddMMyyyy" />

					"txnDate":"<mba:out name="TXN_DATE" object="cache" />",

					<mba:cget var="freqType" name="REC_FREQ"/>
								
					<mba:set var="freqDesc" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'MDMF',freqType)}" />
					
					"frequency":"${freqDesc}",
					
					"noOfInstallments":"<mba:out name="REC_INSTLMNT" object="cache" />",
					
					"noOfDays":"<mba:out name="REC_NDAYS" object="cache" />",
					
					<mba:cget var="holCrit" name="HOL_CRIT"/>
					
					<mba:set var="holCritDesc" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'HOL',holCrit)}" />
					
					"holiday":"${holCritDesc}",
					
					"remarks":"<mba:out name="REMARKS" object="cache" />",

					"exchangeRate":"<mba:out name="EXCHANGE_RATE" object="cache" />",
						
"message" : "<mba:out name="MESSAGE_DESCRIPTION" object="cache"/>",
"sessKey" :"<mba:out name="SESSION_KEY" object="cache"/>",
"mbParam":"<mba:mbparam/>"


}