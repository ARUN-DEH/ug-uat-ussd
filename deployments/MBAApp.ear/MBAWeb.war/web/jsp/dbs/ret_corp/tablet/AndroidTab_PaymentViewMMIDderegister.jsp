<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="cache"></mba:set>

<Viewcontainer id="AndroidTab_PaymentViewMMIDderegister" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">

	<Panel id="Payment_PNL_Workflow" sepspacing="0">

		<Panel id="help" styleclass="Transfers_Panel_Components_Help">
			<mba:Help/>
		</Panel>
		
		<Panel id="message" styleclass="Transfers_Panel_Components">
			<Label id="Payment_LBL_MMID_REGISTERED" styleclass="Imps_LBL_Success">
				<mba:message key="IMPSTransfer.MMID_is_successfully_Deregistered"/>
			</Label>
		</Panel>

		<Panel id="Account" styleclass="Transfers_Panel_Components">
			<Label id="Payment_LBL_ACC_NUMBER" styleclass="ACop_LBL_accDetleft"><mba:message key="IMPSManageBenf.Account_Number"/></Label>

			<Label id="Payment_LBL_ACC_ID" styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out value="${cm.cache['AcctID']}" entity="ACCOUNTID"/>
			</Label>
		</Panel>

		
		<Panel id="ButtonPanel"  styleclass="TransfersButton_Panel" sepspacing="0" >
			<Button id="Activate" name="Activate" type="button" value="Login" anchor="AndroidTab_IMPSPayment&amp;Index=0&amp;menuId=IMPSFT&amp;CLICKED=TXN" styleclass="Imps_BlueButton_Ok" bgimagesrc="primary_action_blue.png">
				<mba:message key="IMPSManageBenf.Ok"/>
			</Button>
		</Panel>

	</Panel>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>
</Viewcontainer>