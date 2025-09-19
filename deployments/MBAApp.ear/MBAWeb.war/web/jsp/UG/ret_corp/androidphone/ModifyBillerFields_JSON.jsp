<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
<mba:set var="payeeFormat"  value="${requestScope['UI_CACHE_MANAGER'].cache['PAYEE_FORMAT']}" />
<mba:set var="consumerCode"  value="${requestScope['UI_CACHE_MANAGER'].cache['CONSUMER_CODE']}" />
<mba:set var="payeeDelim" value='${fn:replace(payeeFormat,":t","#")}' scope="request"></mba:set>
<mba:set value="${ValueObject8}" var="billers" ></mba:set>
{

"billerName":"<mba:out value="${billers.billerName}"/>",

"billerType":"<mba:out value="${billers.billerDesc}"/>",

"billerAutoPay":"<mba:out value="${billers.autoPayRequired}"/>",

"billerNickName":"<mba:out value="${billers.billerNickName}"/>",
				
"billerSubscriptionDate":"<mba:out value="${billers.subscriptionDate}"/>",

"consumer":"<mba:out value="${consumerCode}"/>",
"limitAmount":"<mba:out value="${billers.limitAmount}"/>",
	"maxAmntFlag":"<mba:out value="${MAX_AMT_FLG}"/>",	
"payeeLabel":[
					<mba:if test="${fn:length(fn:trim(payeeDelim))>0}" >
					<c:forTokens items="${payeeDelim}" delims="#" var="field" varStatus="position">
											{
													"payeeLabelName":"${fn:split(field,'|')[0]}",												
													"payeeLabelValue":"${fn:split(consumerCode,'|')[position.index]}",			
													"payeeLabelIndex":"${position.index}", 
													<mba:if test="${fn:length(fn:split(field,'|'))>3}">
													<mba:choose>
													<mba:when test="${fn:split(field,'|')[3] eq 'NUMERIC'}">
													"payeeLabelType":"numeric",
													</mba:when>
													<mba:otherwise>
													"payeeLabelType":"alphaNumeric",
													</mba:otherwise>
													</mba:choose>
													</mba:if>
													"payeeInputSize":"${fn:split(field,'|')[2]}"
											}${!position.last ? ',' : ''}
					</c:forTokens>
					</mba:if>
					],
	
		
		

	<mba:if test="${billers.regBillerType eq 'SP' ||  billers.regBillerType eq 'SB'}">

"autoPayOption":[
		<mba:forEach items="${ValueObject5}" var="cocd" varStatus="i">
			{
				"desc":"<mba:out value="${cocd.description}"/>",
				"code":"<mba:out value="${cocd.code}"/>"
			}${!i.last ? ',' : ''}	
		</mba:forEach>
],
									
"billerAutoPay":"${billers.autoPayRequired}",							

"autoPayMode":[
  	<mba:forEach items="${ValueObject6}" var="cocd" varStatus="i" >
  	
			{						
			    "autoPayModeDesc":"<mba:out value="${cocd.description}"/>",
				"autoPayModeCode":"<mba:out value="${cocd.code}"/>"
			}${!i.last ? ',' : ''}	
			<mba:if test="${cocd.description eq billers.autoPayMode}">
				<mba:set var="autopaymode" value="${cocd.code}"></mba:set>
			</mba:if>
</mba:forEach>
	],	
					
"billerAutoPayMode":"${autopaymode}",					
"limitAmount":"<mba:out value="${billers.limitAmount}"/>",

<mba:set var="debitAccount" value="${billers.debitAccount}"></mba:set>

"debitAccount":[
<mba:forEach items="${ValueObject1}" var="accounts" varStatus="frmindex">

	{
		 "accountID":"<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
		 "debitAccountNickName":"<mba:out value="${accounts.accountNickName}" />" ,
		 "debitAccountType":"<mba:out value="${accounts.accountType}" />",
		 "accountIndex":"<mba:out value="${frmindex.index}"/>"
	}${!frmindex.last ? ',' : ''}
	
	 <mba:if test="${accounts.accountNumber eq debitAccount}">
			<mba:set var="selected" value="${frmindex.index}"></mba:set>
	 </mba:if>	
 	     					
 </mba:forEach>
],       
"selectedAccountIndex":"${selected}",	
</mba:if>	
"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
"mbParam": "<mba:mbparam />"

}
	