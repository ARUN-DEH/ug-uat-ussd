<%@ include file="CommonInclude.jsp"%>
{
	"goalID":"<mba:out value="${GoalAccDetailsVO.getGOALID()}" />",
	"goalDescription":"<mba:out value="${GoalAccDetailsVO.getGOALDESCRIPTION()}" />",
	"goalType":"<mba:out value="${GoalAccDetailsVO.getGOALTYPE()}" />",
	"goalStartDate": "<mba:out value="${GoalAccDetailsVO.getGOALSTARTDATE()}"/>",
	"goalEndDate": "<mba:out value="${GoalAccDetailsVO.getGOALENDDATE()}" />",
	"goalCurrency":"<mba:out value="${GoalAccDetailsVO.getGOALCURRENCY()}" />",
	"goalSavingsAmount":"<mba:out value="${GoalAccDetailsVO.getSAVINGSAMOUNT()}" />",
	"goalTargetAmount":"<mba:out value="${GoalAccDetailsVO.getTARGETAMOUNT()}" />",
	"goalLoanAmount":"<mba:out value="${GoalAccDetailsVO.getLOANAMOUNT()}" />",
	"actualGoalAmount":"<mba:out value="${GoalAccDetailsVO.getACTUALGOALAMOUNT()}" />",
	"monthlyAmount":"<mba:out value="${GoalAccDetailsVO.getMONTHLYAMOUNT()}" />",
	"amountYouCanBarrow":"<mba:out value="${GoalAccDetailsVO.getAMOUNTYOUCANBORROW()}" />",
	"finalBalanceAmount":"<mba:out value="${GoalAccDetailsVO.getFINALBALANCEAMOUNT()}" />",
	"goalAcctASSOid":"<mba:out value="${GoalAccDetailsVO.getGOALACCTASSOID()}" />",
	"goalAccNickName":"<mba:out value="${GoalAccDetailsVO.getACCTNICKNAME()}" />",
	"goalAccCurrency":"<mba:out value="${GoalAccDetailsVO.getACCTCURRENCY()}" />",
	"goalTenure":"<mba:out value="${GoalAccDetailsVO.getTENOR()}" />",
	<c:if test="${GoalAccDetailsVO.getPAYFREQTYPE() eq 'M'}">
	"goalFrequency":"Monthly",
	</c:if> 
	<c:if test="${GoalAccDetailsVO.getPAYFREQTYPE() eq 'F'}">
	"goalFrequency":"Fortnightly",
	</c:if> 
	"index":"<mba:out value="${position.index}"/>",
	"sessKey":"<mba:out name="SESSION_KEY" object="cache" />",
	"mbParam":"<mba:mbparam />"
}