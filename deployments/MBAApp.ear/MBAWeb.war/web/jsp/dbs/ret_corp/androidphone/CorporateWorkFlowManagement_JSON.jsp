<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
	  <mba:choose>
		<mba:when test="${cfn:length(WFRULE) eq 0}">
			<mba:choose>
				<mba:when test="${MB_TXN_TYPE eq 'ADD_BILLER'}">
					<jsp:forward page="Panel_BillerDetailsConfirm.jsp"></jsp:forward>
				</mba:when>
				<mba:when test="${MB_TXN_TYPE eq 'MOD_BILLER'}">
					<jsp:forward page="ModifyBillerPreviewConfirmation.jsp"></jsp:forward>
				</mba:when>
				<mba:when test="${MB_TXN_TYPE eq 'DEL_BILLER'}">
					<jsp:forward page="DeleteBillerPreviewConfirmation.jsp"></jsp:forward>
				</mba:when>
				<mba:when test="${MB_TXN_TYPE eq 'ADD_H_BNF'}">
					<jsp:forward page="Panel_PreviewAddHomeBankBeneficiary.jsp"></jsp:forward>
				</mba:when>
				<mba:when test="${MB_TXN_TYPE eq 'ADD_O_BNF'}">
					<jsp:forward page="Panel_PreviewAddOtherBankBeneficiary.jsp"></jsp:forward>
				</mba:when>
				<mba:when test="${MB_TXN_TYPE eq 'DEL_BNF'}">
					<jsp:forward page="DeleteBeneficiaryPreview.jsp"></jsp:forward>
				</mba:when>
				<mba:when test="${MB_TXN_TYPE eq 'MOD_BNF'}">
					<jsp:forward page="Panel_PreviewEditBeneficiary.jsp"></jsp:forward>
				</mba:when>
				<mba:when test="${MB_TXN_TYPE eq 'AAD'}">
					<jsp:forward page="ApplyDebitCardPreviewConf_JSON.jsp"></jsp:forward>
				</mba:when>
				<mba:when test="${MB_TXN_TYPE eq 'BDC'}">
					<jsp:forward page="Panel_BlockDebitCardConfirm.jsp"></jsp:forward>
				</mba:when>
				<mba:when test="${MB_TXN_TYPE eq 'NDP'}">
					<jsp:forward page="RequestATMPinPreviewConf_JSON.jsp"></jsp:forward>
				</mba:when>
					<mba:when test="${MB_TXN_TYPE eq 'RDO'}">
					<jsp:forward page="Panel_OpenRecuuringDepositConfirm.jsp"></jsp:forward>
				</mba:when>
					<mba:when test="${MB_TXN_TYPE eq 'RDB'}">
					<jsp:forward page="Panel_BreakRecuuringDepositConfirm.jsp"></jsp:forward>
				</mba:when>
				<mba:when test="${MB_TXN_TYPE eq 'ACO'}">
					<jsp:forward page="OperativeAccountOpening_Confirm_JSON.jsp"></jsp:forward>
				</mba:when>
				<mba:when test="${MB_TXN_TYPE eq 'ADP'}">
					<jsp:forward page="ActivateDebitCardConf_JSON.jsp"></jsp:forward>
				</mba:when>
				<mba:when test="${MB_TXN_TYPE eq 'CDC'}">
					<jsp:forward page="CancelDebitCardConf_JSON.jsp"></jsp:forward>
				</mba:when>
				<mba:when test="${MB_TXN_TYPE eq 'DPC'}">
					<jsp:forward page="Panel_ChangeDebitCardPinConf.jsp"></jsp:forward>
				</mba:when>
				<mba:when test="${MB_TXN_TYPE eq 'DCL'}">
					<jsp:forward page="ChangeDebitCardLimitConf_JSON.jsp"></jsp:forward>
				</mba:when>
				<mba:when test="${MB_TXN_TYPE eq 'ODS'}">
					<jsp:forward page="FetchOD_Setting_Confirm_JSON.jsp"></jsp:forward>
				</mba:when>
				<mba:when test="${MB_TXN_TYPE eq 'NAP'}">
					<jsp:forward page="CreditCardPinPreviewConf_JSON.jsp"></jsp:forward>
				</mba:when>
			</mba:choose>
		</mba:when>
		<mba:otherwise>
			<jsp:forward page="DisplayRoleDetails.jsp"></jsp:forward>
		</mba:otherwise>
	</mba:choose>
