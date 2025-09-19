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
						
				"statementfrequencyList" : [
				        <mba:forEach items="${STMNT_FREQ}" var="stmntfreq" varStatus="stmntfreqPosition">
				         {
				             "content": "<mba:out value="${stmntfreq.description}" />",
				             "value": "<mba:out value="${stmntfreq.code}" />"
				         }${!stmntfreqPosition.last ? ',' : ''}
				          </mba:forEach>
				    	],
				  "sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
                  "mbParam": "<mba:mbparam />"
}
	