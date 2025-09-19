<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
<mba:set var="payeeFormat"  value="${requestScope['UI_CACHE_MANAGER'].cache['PAYEE_FORMAT']}" />
<mba:set var="consumerCode"  value="${requestScope['UI_CACHE_MANAGER'].cache['CONSUMER_CODE']}" />
<mba:set var="payeeDelim" value='${fn:replace(payeeFormat,":t","#")}' scope="request"></mba:set>

{
	
"billerDetails":
{
	<mba:set value="${ValueObject8}" var="billers" ></mba:set>
	
	"billerName":"<mba:out value="${billers.billerName}"/>",
	
	"billId":"<mba:out value="${billers.regBillerId}"/>",
					 
	"billerType":"<mba:out value="${billers.billerDesc}"/>",
					 
	"billerNickName":"<mba:out value="${billers.billerNickName}"/>",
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
					 
					 
	"billerSubscriptionDate":"<mba:out value="${billers.subscriptionDate}"/>",
	
	"billerConsumerCode":"<mba:out value="${billers.consumerCode}"/>",
	
	"autoPayRequired":"<mba:out value="${billers.autoPayRequired}"/>",
	
	"billerLogo":"<mba:out value="${billers.billerLogo} "/>",
	"limitAmount":"<mba:out value="${billers.limitAmount} "/>",
	"maxAmntFlag":"<mba:out value="${MAX_AMT_FLG}"/>"
	
					
	
	<mba:set var="status" value="Yes"></mba:set>
	<mba:choose>
	<mba:when test="${billers.autoPayRequired eq status}">
		,"billerPayMode":"<mba:out value="${billers.autoPayMode}"/>"
		,"autoPayModeType":"<mba:out value="${billers.autoPayModeType}"/>"	
		,"billerLimitAmount":"<mba:out value="${billers.limitAmount}"/>",
		 "billerLimitCurrency":"<mba:out value="${currency}"/>"	
	,"billerDebitAccount":"<mba:out value="${billers.debitAccount}"/>"

</mba:when>
</mba:choose>
},
"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
"mbParam": "<mba:mbparam />"
	
}