<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
{


				"mobileNumber":"<mba:out value="${mobileNumberLocalCode}"/>",
"toAccountList":[
						<mba:forEach items="${VO_OPR_AC_LIST}" var="accounts" varStatus="position">
						<mba:choose>
						<mba:when test='${position.last}'>
			{
						 "accountNumber":"<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
												"accountNickName": "<mba:out value="${accounts.accountNickName}" />",
						
							"accountIndex":"<mba:out value="${position.index}"/>",
											       		"accountBalance": "<mba:out value="${accounts.accountBalance}" />",
							
							"currency": "KES"
			}
			</mba:when>
				<mba:otherwise>
				{
				       	    "accountNumber":"<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
												"accountNickName": "<mba:out value="${accounts.accountNickName}" />",
						
							"accountIndex":"<mba:out value="${position.index}"/>",
											       		"accountBalance": "<mba:out value="${accounts.accountBalance}" />",
							
							"currency": "KES"
				},
						</mba:otherwise>
						</mba:choose>
						</mba:forEach>
				],	
				  "sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
                  "mbParam": "<mba:mbparam />"
}