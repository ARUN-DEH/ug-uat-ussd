<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
{
"bankDetails":[
<mba:forEach items="${ValueObject4}" var="bankBranch" varStatus = "bankIndex">
	<mba:choose>
<mba:when test='${bankIndex.last}'>
{
"bankName":"<mba:out value="${bankBranch.institutionNames}" />",
"bankValue":"<mba:out value="${bankBranch.routingNos}"/>",
<mba:choose>
  <mba:when test="${BNF_NETWORK_TYPE ne 'PSL' }">
     "branchName":"<mba:out value="${bankBranch.branchNames}"/>",
     "bankBranch":"<mba:out value="${bankBranch.institutionNames}" /> - <mba:out value="${bankBranch.branchNames}"/>",
  </mba:when>
  <mba:otherwise>
    "branchName":"",
    "bankBranch":"<mba:out value="${bankBranch.institutionNames}" />",
  </mba:otherwise>
</mba:choose>
"branchAddress":"<mba:out value="${bankBranch.address}"/>",
"bankRefNo":"<mba:out value="${bankBranch.bankRefNo}"/>",
"City" : "<mba:out value="${bankBranch.cityZipCode}"/>",
"Country":"${fn:getCocdValue(cm,'CNT',bankBranch.countryCodes)}"

}
</mba:when>
<mba:otherwise>
	{
"bankName":"<mba:out value="${bankBranch.institutionNames}" />",
"bankValue":"<mba:out value="${bankBranch.routingNos}"/>",
<mba:choose>
  <mba:when test="${BNF_NETWORK_TYPE ne 'PSL' }">
     "branchName":"<mba:out value="${bankBranch.branchNames}"/>",
     "bankBranch":"<mba:out value="${bankBranch.institutionNames}" /> - <mba:out value="${bankBranch.branchNames}"/>",
  </mba:when>
  <mba:otherwise>
    "branchName":"",
    "bankBranch":"<mba:out value="${bankBranch.institutionNames}" />",
  </mba:otherwise>
</mba:choose>
"branchAddress":"<mba:out value="${bankBranch.address}"/>",
"bankRefNo":"<mba:out value="${bankBranch.bankRefNo}"/>",
"City" : "<mba:out value="${bankBranch.cityZipCode}"/>",
"Country":"${fn:getCocdValue(cm,'CNT',bankBranch.countryCodes)}"
								},
									</mba:otherwise>
			</mba:choose>	
									</mba:forEach>
								],
							
"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
"mbParam": "<mba:mbparam />"
			}