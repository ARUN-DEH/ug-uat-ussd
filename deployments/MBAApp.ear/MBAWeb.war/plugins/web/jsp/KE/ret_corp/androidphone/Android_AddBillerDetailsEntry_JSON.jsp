<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
<mba:set var="billersIndex"  value="${requestScope['UI_CACHE_MANAGER'].cache['BILLER_INDEX']}" />
<mba:set var="billerName"  value="${requestScope['UI_CACHE_MANAGER'].cache['BILLER_NAME']}" />
<mba:set var="payeeFormat"  value="${requestScope['UI_CACHE_MANAGER'].cache['PAYEE_FORMAT']}" />
<mba:set var="payeeDelim" value='${fn:replace(payeeFormat,":t","#")}' scope="request"></mba:set>
<mba:set var="delim" value="#" scope="request"></mba:set>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
	{	
		"billerName":"${fn:split(billerName,delim)[0] }",
		"billerID":"${fn:split(billerName,delim)[1] }",
		"billerType":"${fn:split(billerName,delim)[2] }",
		"billerTypeDesc":"<mba:out name="BillerTypeDesc" object="cache" />",
		<mba:set var="selectedBiller" value="${ValueObject5[billersIndex]}" ></mba:set>	
		"payeeLabel":[
					<mba:if test="${fn:length(fn:trim(payeeDelim))>0}" >
					<c:forTokens items="${payeeDelim}" delims="#" var="field" varStatus="position">  
											{
													"payeeLabelName":"${fn:split(field,'|')[0]}",
													"payeeLabelIndex":"${i.index}",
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
	
					<mba:set var="billerType" value="${cm.cache['BILLER_TYPE']}"></mba:set>
					<mba:if test="${billerType eq 'SP' || billerType eq 'SB'}">	
					
		"autoPayOption":[
			<mba:forEach items="${ValueObject6}" var="cocd" varStatus="position">
											{		 
													"desc":"<mba:out value="${cocd.description}"/>",
													"code":"<mba:out value="${cocd.code}"/>"
											}${!position.last ? ',' : ''}
  			</mba:forEach>
		
						],
		"autoPayMode":[
			<mba:forEach items="${ValueObject7}" var="cocd" varStatus="position">
										
											{
													 "autoPayModeDesc":"<mba:out value="${cocd.description}"/>",
													 "autoPayModeCode":"<mba:out value="${cocd.code}"/>"
											}${!position.last ? ',' : ''}
		                </mba:forEach>
		],
		"debitAccount":[
				  <mba:forEach items="${ValueObject1}" var="accounts" varStatus="position">
										  {
													"accountID":"<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
													"debitAccountCurrencyCode":"<mba:out value="${accounts.currencyCode}" />",
													"debitAccountNickName":"<mba:out value="${accounts.accountNickName}" />",
													"debitAccountType":"<mba:out value="${accounts.accountType}" />",
													"accountIndex":"<mba:out value="${position.index}"/>"
										  }${!position.last ? ',' : ''}
						</mba:forEach>
						],	
			
			</mba:if>
	"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
	"mbParam": "<mba:mbparam />"
	}
