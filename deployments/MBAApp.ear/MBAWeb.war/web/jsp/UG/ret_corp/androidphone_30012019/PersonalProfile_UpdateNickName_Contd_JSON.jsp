<%@ include file="CommonInclude.jsp"%>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
{
	"updateNickName": [
			<mba:choose>
				<mba:when test="${empty UpdatedAccountAndNickName}">
				</mba:when>
				<mba:otherwise>
					<mba:forEach items="${UpdatedAccountAndNickName}" var="accounts"  varStatus="location">					
					<mba:choose>
					
					<mba:set var="field" value="${accounts}"></mba:set>		
					<c:set var="accountNumber" value="${fn:split(field,'|')[1]}" ></c:set>		
					<mba:when test='${location.last}'>
					{
						
					
					"accountNickName":"${fn:split(field,'\\|')[5]}",
					"accountNumber": "<mba:out value="${accountNumber}" entity="ACCOUNTID"/>",
                    "accountNumberValue": "${fn:split(field,'\\|')[4]}",
					"subAccountTypeDesc":"${fn:split(field,"|")[3]}"	
					}
					</mba:when>
					<mba:otherwise>
					{			
					
					"accountNickName":"${fn:split(field,'\\|')[5]}",
					"accountNumber": "<mba:out value="${accountNumber}" entity="ACCOUNTID"/>",
                    "accountNumberValue": "${fn:split(field,'\\|')[4]}",
					"subAccountTypeDesc":"${fn:split(field,"|")[3]}"
					},
					</mba:otherwise>
					</mba:choose>
					</mba:forEach>
				</mba:otherwise>
				</mba:choose>
			],
"auth":"<mba:authorization />",
"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
"mbParam":"<mba:mbparam/>"
					
}

























