<%@ include file="CommonInclude.jsp" %>
<%@ page buffer="128kb" %>

<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

<Viewcontainer id="AndroidTab_PaymentRegMMIDSuccess" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">

	<Panel id="Payment_PNL_Workflow" sepspacing="0" >

		<Panel id="help" styleclass="Transfers_Panel_Components_Help">
			<mba:Help/>
		</Panel>
		
		<Panel id="message" styleclass="Transfers_Panel_Components">
			<Label id="Payment_LBL_MMID_is_successfully_generated" styleclass="Imps_LBL_Success">
				<mba:message key="IMPSTransfer.MMID_is_successfully_generated"/>
			</Label>
		</Panel>

		<Panel id="MMID" styleclass="Transfers_Panel_Components">
			<Label id="Payment_LBL_MMID"  styleclass="ACop_LBL_accDetleft"><mba:message key="IMPSManageBenf.MMID"/></Label>

			<Label id="Payment_LBL_MMID_Val"  styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="MMID" object="cache"/>
			</Label>
		</Panel>
		
		<Panel id="Account" styleclass="Transfers_Panel_Components">
			<Label id="Payment_LBL_ACC_ID" styleclass="ACop_LBL_accDetleft"><mba:message key="IMPSManageBenf.Account_Number"/></Label>
			<mba:set var="acct" value="${cm.cache['AcctID']}"/>
			<Label id="Payment_LBL_AccID" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out value="${cm.cache['AcctID']}" entity="ACCOUNTID"/>
			</Label>
		</Panel>

		<Panel id="Mobile" styleclass="Transfers_Panel_Components">
			<Label id="Payment_LBL_MOB_NUMBER" styleclass="ACop_LBL_accDetleft">
				<mba:message key="IMPSManageBenf.Mobile_Number"/>
			</Label>

			<Label id="Payment_LBL_MobileNo"  styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out name="MobileNo" object="cache"/>
			</Label>
		</Panel>


		<Panel id="ButtonPanel"  styleclass="TransfersButton_Panel" sepspacing="0" >
			<Button id="Activate" name="Activate" type="button" value="Login"  anchor="AndroidTab_PaymentRegMMID&amp;menuId=RGMMID&amp;TabValue=REGMMID&amp;CLICKED=REGMMID&amp;Index=0" styleclass="Transfer_BlueButton_Ok" bgimagesrc="primary_action_blue.png">
				<mba:message key="IMPSManageBenf.Ok"/>
			</Button>
		</Panel>

	</Panel>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>
</Viewcontainer>