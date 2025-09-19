<%@ include file="CommonInclude.jsp"%>
{

 "goalAccountsList" : [
 					<mba:forEach items="${GOAL_ACCS_LIST}" var="goalAccount" varStatus="position">
						<mba:choose>
						{
						"goalDescription":"<mba:out value="${goalAccount.getGOALDESCTIPTIONLIST()}" />",
						"goalType":"<mba:out value="${goalAccount.getGOALTYPE()}" />",
						"goalStartDate": "<mba:out value="${goalAccount.getGOALSTARTDATE()}"/>",
						"goalEndDate": "<mba:out value="${goalAccount.getGOALENDDATE()}" />",
						"goalCurrency":"<mba:out value="${goalAccount.getGOALCURRENCY()}" />",
						"goalAmount":"<mba:out value="${goalAccount.getGOALAMOUNT()}" />",
						"percentageGoalAchieved":"<mba:out value="${goalAccount.getPERCENTAGEGOALACHIEVED()}" />",
						"goalProgress":"<mba:out value="${goalAccount.getGOALPROGRESS()}" />",
						"pendingAction":"<mba:out value="${goalAccount.getPENDINGACTION()}" />",
						"goalID":"<mba:out value="${goalAccount.getGOALID()}" />",
						"goalAccountNumber":"<mba:out value="${goalAccount.getGOALACCOUNTNUMBER()}" />",
						"goalAccountNickname":"<mba:out value="${goalAccount.getGOALACCOUNTNICKNAME()}" />",
						"goalAccountCurrency":"<mba:out value="${goalAccount.getGOALACCOUNTCURRENCY()}" />",
						"goalAccountBalance":"<mba:out value="${goalAccount.getGOALACCOUNTBALANCE()}" />",
						"goalAccountBranchCode":"<mba:out value="${goalAccount.getGOALACCOUNTBRANCHCODE()}" />",
						"goalAccountBankCode":"<mba:out value="${goalAccount.getGOALACCOUNTBANKCODE()}" />",
						"index":"<mba:out value="${position.index}"/>"
						<mba:when test='${position.last}'>
						}
						</mba:when>
						<mba:otherwise>
						},
						</mba:otherwise>
						</mba:choose>
					</mba:forEach>    	
					],
 "sessKey":"<mba:out name="SESSION_KEY" object="cache" />",
 "mbParam":"<mba:mbparam />"
}