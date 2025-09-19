<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
{


    <c:set var="online" value="${requestScope['UI_CACHE_MANAGER'].cache['APCC_ONLINE']}" />
    <c:set var="offline" value="${requestScope['UI_CACHE_MANAGER'].cache['APCC_OFFLINE']}" />
	"online":"<mba:out name="APCC_ONLINE" object="cache" />",
	"offline":"<mba:out name="APCC_OFFLINE" object="cache" />",
	"name":"<mba:out name="NAME" object="cache" />",
    "mailingAddress":"<mba:out name="MADDR" object="cache" />",
    "dateOfBirth":"<mba:out name="DOB" object="cache" />",
	"income":"<mba:out name="INCOME_DESC" object="cache" />",
	"occupation":"<mba:out name="OCCUPATION_DESC" object="cache" />",
	"cardType":"<mba:out name="CARDTYPE_DESC" object="cache" />",
	 "requestMode":"${REQUEST_MODE_FLAG}",

	<mba:choose>
					<mba:when test="${NORULES eq 'N'}">
					
					<mba:set var="selectedRule" value="${WFRULE[0]}"></mba:set>  
	
					"ruleAuthority": [{
                       "rules": [{
                                       "ruleId": "<mba:out value="${selectedRule.ruleId}"></mba:out>",
                                       "ruleValue": "<mba:out value="${selectedRule.ruleAuthority}"></mba:out>",
                                       "noOfApprovers": "<mba:out value="${selectedRule.noOfApprovers}"></mba:out>",
                                       "followHierarchy": "<mba:out value="${selectedRule.followHierarchyFlag}"></mba:out>"
                       }]
					}],
						
	
					"userRoleDetails":[
					<mba:forEach items="${ROLE_DETAILS}" var="roleDetails" varStatus="rowCounter">
					{						
						<mba:choose>
						<mba:when test="${selectedRule.followHierarchyFlag eq 'Y'}">					
							"roleDetailDesc":"<mba:out value="${roleDetails[0].roleDesc}" />",
						</mba:when>
						<mba:otherwise>
							"roleDetailDesc":"Select User",
						</mba:otherwise>
						</mba:choose>
			
			
					"userRole":[
					{
						"userId":"ALL",
						"userRoleDesc":"ALL ROLE",
						"userIdValue":"ALL"
					},
					<mba:forEach items="${roleDetails}" var="role" varStatus="position">
					{
						<mba:choose>
						<mba:when test="${selectedRule.followHierarchyFlag eq 'Y'}">
							"userId":"<mba:out value="${role.userId}" />",
						</mba:when>
						<mba:otherwise>
							"userId":"<mba:out value="${role.userId}-${role.roleDesc}" />",
							"userRoleDesc":"<mba:out value="${role.roleDesc}" />",
						</mba:otherwise>
						</mba:choose>

				  "userIdValue":"<mba:out value="${role.userId}" />"
				}			
				
				${!position.last ? ',' : ''}
			</mba:forEach>
			]
			}
			${!rowCounter.last ? ',' : ''}
			</mba:forEach>
			],
			</mba:when>
			</mba:choose>
			
				"confirmPageData" : [
						
	                 "ID_FIRST_NAME:<mba:out name="NAME" object="cache"/>",
	                 "ID_MIDDLE_NAME:<mba:out name="MIDDLENAME" object="cache"/>",
	                 "ID_LAST_NAME:<mba:out name="LAST_NAME" object="cache"/>",
	                 "ID_DISPLAY_NAME:<mba:out name="DISPLAY_NAME" object="cache"/>",
	                 "ID_PHYSICAL_ADDRESS:<mba:out name="PHYSICAL_ADDRESS" object="cache"/>",
	                 "ID_MOBILE_NUMBER:<mba:out name="MOBILE_NUMBER" object="cache"/>",
					 "ID_EMAIL_ID:<mba:out name="EMAIL_ID" object="cache"/>",
					 <mba:cget var="currType" name="GCURRENCY"/>
                     <mba:set var="currDesc" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'CRN',currType)}" />
                     "ID_GROSS_SALARY:${currDesc}<mba:out name="GROSS_SALARY" object="cache"/>",
                     
                     <mba:cget var="currType1" name="NETCURRENCY"/>
                     <mba:set var="currDesc1" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'CRN',currType1)}" />
                     "ID_NETINCOME:${currDesc1}<mba:out name="NETINCOME" object="cache"/>",
                     
                     <mba:cget var="cardtype" name="CARDTYPE"/>
                     <mba:set var="selcardtype" value="${fn:getCocdValue(requestScope['UI_CACHE_MANAGER'],'CCT',cardtype)}" />
                     "ID_CARDTYPE:${selcardtype}",
					 
					
					], 
	 
    "auth":"<mba:authorization/>",
    <jsp:include page="Android_SecAuthModeDisplay_JSON.jsp"></jsp:include>
    "sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
    "mbParam":"<mba:mbparam/>"
}