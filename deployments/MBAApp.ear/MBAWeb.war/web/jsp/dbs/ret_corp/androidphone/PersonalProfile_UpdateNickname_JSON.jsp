<%@ include file="CommonInclude.jsp"%>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
{


"updateNickName": [	

<mba:forEach items="${valueObject5}" var="accountNumberNickName" varStatus="position">
	
	<c:set var="accountName" value="${accountNumberNickName.concatAccountNickNameAccountNum}" ></c:set>	
	<mba:choose>
	
	   <c:set var="accountNickName" value="${fn:split(accountName,'|')[0]}" ></c:set>
	   <mba:if test="${fn:split(accountName,'|')[0] eq 'NA' }" >
		<c:set var="accountNickName" value="" ></c:set>	
	   </mba:if>
	   	<c:set var="accountNumber" value="${fn:split(accountName,'|')[1]}" ></c:set>
		<mba:when test='${position.last}'>
			{	
			"accountNickName":"${accountNickName}",
			"accountNumber":"<mba:out value="${accountNumber}" entity="ACCOUNTID"/>",
			"accountNumberValue":"${fn:split(accountName,"|")[2]}",
			"subAccountTypeDesc":"${fn:split(accountName,"|")[3]}"
				
				
			}
		</mba:when>
	<mba:otherwise>
			{			
			"accountNickName":"${accountNickName}",
			"accountNumber":"<mba:out value="${accountNumber}" entity="ACCOUNTID"/>",
			"accountNumberValue":"${fn:split(accountName,"|")[2]}",
			"subAccountTypeDesc":"${fn:split(accountName,"|")[3]}"
			},
	</mba:otherwise>
	</mba:choose>
</mba:forEach>
],

  "sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
  "mbParam":"<mba:mbparam/>"


}





















