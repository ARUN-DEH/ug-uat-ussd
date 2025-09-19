<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
{


"accountsList":[
						<mba:forEach items="${VO_OPR_AC_LIST}" var="accounts" varStatus="position">
						<mba:choose>
						<mba:when test='${position.last}'>
			{
						 "accountNumber":"<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
						
							"index":"<mba:out value="${position.index}"/>"
			}
			</mba:when>
				<mba:otherwise>
				{
				       	    "accountNumber":"<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
						
							"index":"<mba:out value="${position.index}"/>"
				},
						</mba:otherwise>
						</mba:choose>
						</mba:forEach>
				],
				"mobileNumber":"<mba:out value="${mobileNumber}"/>",
				"regMobileNo":"<mba:out value="${mobileNumber}"/>",
				"selectedPrimaryAccount":"<mba:out value="${selectedPrimaryAccount}"/>",
				"USERCHOSENACCID":"<mba:out value="${USERCHOSENACCID}"/>",
				
				  "sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
                  "mbParam": "<mba:mbparam />"
}