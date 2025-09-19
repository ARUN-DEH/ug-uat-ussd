<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>

<Viewcontainer id="AndroidTab_PaymentIMPSBenificiaryPwd" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">

	<Panel id="Payment_PNL_Workflow" sepspacing="0">

 <Panel styleclass="VAS_PNL_bgclor" layout="horizontal" >
			  <Label id="title" name="title" styleclass="ACop_LBL_VasTitle"  ><mba:message key="IMPSTransfer.IMPS_Beneficiary_Title"/></Label>
			</Panel>	

		<Panel id="help" styleclass="Transfers_Panel_Components_Help">
			<mba:Help/>
		</Panel>

		<Panel id="from" styleclass="Transfers_Panel_Components">
			<Label id="Payment_LBL_From" styleclass="ACop_LBL_accDetleftAdhoc"><mba:message key="IMPSTransfer.FROM"/> </Label>

			<Label id="Payment_LBL_Account_ID" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out value="${cfn:split(param.account,'%7C')[0] }" entity="ACCOUNTID"/>
			</Label>
		</Panel>
		
		<Panel id="Beneficiary" styleclass="Transfers_Panel_Components">
			<Label id="Payment_LBL_NickName" styleclass="ACop_LBL_accDetleftAdhoc"><mba:message key="IMPSManageBenf.Nick_Name"/></Label>

			<Label id="Payment_LBL_BENF_NICKNAME" styleclass="ACop_LBL_accDetRightTransfer">
				${BENF_NICKNAME}
			</Label>
		</Panel>

		<Panel id="Amount" styleclass="Transfers_Panel_Components">
			<Label id="Payment_LBL_Amount" styleclass="ACop_LBL_accDetleftAdhoc">
				<mba:message key="IMPSTransfer.Amount"/>
			</Label>

			<Label id="Payment_LBL_INR" styleclass="ACop_LBL_accDetRightTransfer">
				${ENTRY_AMT} <mba:message key="IMPSTransfer.INR"/>
			</Label>
		</Panel>
		
 		<Panel id="remarks" styleclass="Transfers_Panel_Components">
			<Label id="Payment_LBL_Remark" styleclass="ACop_LBL_accDetleftAdhoc">
				<mba:message key="IMPSManageBenf.Remarks"/>
			</Label>
			
			<Label id="Payment_LBL_Remarks" styleclass="ACop_LBL_accDetRightTransfer">
				${Remarks}
			</Label>
		</Panel>

<Panel id="line" styleclass="Transfers_Panel_Components">
			<Image id="Payment_IMG_Page_Seperator" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style"/>
		</Panel>

		<mba:authorization/>

		

		<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="24" layout="horizontal" >
			<Button id="ResetBenfTransfer" name="ResetBenfTransfer" type="button" value="Login" styleclass="Button_rightGrey_TransferMain" bgimagesrc="secondary_action_grey.png">
				<mba:message key="IMPSManageBenf.Modify"/>
				<Events>
					<Event type="click" action="onbackkeypressed"/>
				</Events>
			</Button>
			<Button id="BtnIMPSBenfFTConfirm" name="BtnIMPSBenfFTConfirm" type="submit" value="Login" styleclass="Button_rightGrey_TransferMainRight" bgimagesrc="primary_action_blue.png">
				<mba:message key="IMPSManageBenf.Submit"/>
			</Button>
		</Panel>
		
		
		            <mba:if test="${not empty (Remarks)}">
						<Input type="text" id="Remarks" name="Remarks" value="<mba:out name="Remarks" object="cache"/>" hidden="1" />
						</mba:if>
		
						<Input type="text" id="account" name="account" value="<mba:out name="account" object="cache"/>" hidden="1" />
						<Input type="text" id="BENF_NICKNAME" name="BENF_NICKNAME" value="<mba:out name="BENF_NICKNAME" object="cache"/>" hidden="1" />
						<Input type="number" id="MMID" name="MMID" value="<mba:out name="MMID" object="cache"/>" hidden="1" />
						<Input type="number" id="MobileNumber" name="MobileNumber" value="<mba:out name="MobileNumber" object="cache"/>" hidden="1" />
						<Input type="text" id="BNF_ACCT_NUMBER" name="BNF_ACCT_NUMBER" value="<mba:out name="BNF_ACCT_NUMBER" object="cache"/>" hidden="1" />
						<Input type="text" id="IFSCCode" name="IFSCCode" value="<mba:out name="IFSCCode" object="cache"/>" hidden="1" />
						
						<Input type="number" id="ENTRY_AMT" name="ENTRY_AMT" value="<mba:out name="ENTRY_AMT" object="cache"/>" hidden="1" />
						<Input type="text" id="FMB_PAGE" name="FMB_PAGE"  value="AndroidTab_PaymentIMPSBenificiaryPwd" hidden="1" />
	</Panel>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>
</Viewcontainer>