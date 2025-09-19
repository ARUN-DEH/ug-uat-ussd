<%@ include file="CommonInclude.jsp" %>	
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
{

 		   
	"fromAccountNo":[
						<mba:forEach items="${VO_OPR_AC_LIST}" var="accounts" varStatus="position">
						<mba:choose>
						<mba:when test='${position.last}'>
			{
						 "accountID":"<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
						
							"accountIndex":"<mba:out value="${position.index}"/>"
			}
			</mba:when>
				<mba:otherwise>
				{
				       	    "accountID":"<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>",
						
							"accountIndex":"<mba:out value="${position.index}"/>"
				},
						</mba:otherwise>
						</mba:choose>
						</mba:forEach>
				],
 "branchList" : [
	<mba:forEach items="${ValueObject7}" var="branchVariable"   varStatus="branchPosition">
			{
				"index":"<mba:out value="${branchVariable.branchId}"  />",
				"indexBranch":"<mba:out value="${branchPosition.index}"  />",
				<mba:choose>
					<mba:when test="${not empty BRANCH_NAME && branchVariable.branchId  eq BRANCH_NAME}">
						"selected":"true",
					</mba:when>
					<mba:otherwise>
						"selected":"false",
					</mba:otherwise>
				</mba:choose>
				"content":"<mba:out value="${branchVariable.branchName}"/>"
			}${branchPosition.last?'':',' }
		</mba:forEach>

			],
"IdProof" : [
        <mba:forEach items="${CUST_ID_PROOF}" var="idProof" varStatus="idProofPosition">
         {
             "content": "<mba:out value="${idProof.description}" />",
             "Value": "<mba:out value="${idProof.code}" />"
         }${!idProofPosition.last ? ',' : ''}
          </mba:forEach>
    	],
"noOfChequeLeaves":[
        <mba:forEach items="${NO_OF_CHEQ_NEW_CHEQ}" var="nofchequebooks" varStatus="Position">
         {
             "value": "<mba:out value="${nofchequebooks.description}" />",
             "content": "<mba:out value="${nofchequebooks.code}" />"
         }${!Position.last ? ',' : ''}
          </mba:forEach>
    	], 			
"sessKey": "<mba:out name="SESSION_KEY" object="cache" />", 
"mbParam": "<mba:mbparam />"
}