<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_RegisteredBillerDetails" layout="vertical"
	bgimagesrc="fb_login_bg.png" pagetype="update">

	<Panel id="AcMails_PNL_Workflow"  sepspacing="0">


		<Panel id="help" styleclass="Transfers_Panel_Components_Help">
			<mba:Help/>
		</Panel>

		<mba:set var="selectedTxn" value="${REGBILLTXNS[txnIndex]}"></mba:set>
		
		<Panel id="from" styleclass="Transfers_Panel_Components">

			<Label styleclass="ACop_LBL_accDetleft"><mba:message key="Approvals.Display.BillerId"/></Label>

			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out value="${selectedTxn.subscriptionId}"/>
			</Label>
			 

		</Panel>
		<Panel id="Biller Name" styleclass="Transfers_Panel_Components">

			<Label styleclass="ACop_LBL_accDetleft"><mba:message key="Approvals.Display.Billername"/></Label>

			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out value="${selectedTxn.billerName}"/>
			</Label>


		</Panel>

		<Panel id="NickName" styleclass="Transfers_Panel_Components">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="Approvals.Display.BNickname"/>
			</Label>

			<Label styleclass="ACop_LBL_accDetRightTransfer">
			<mba:out value="${selectedTxn.billerNickname}"/>
			</Label>

		</Panel>


		<Panel id="date" styleclass="Transfers_Panel_Components">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="Approvals.Display.ReqType"/>
			</Label>

			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out value="${selectedTxn.requestType}"/>
			</Label>

		</Panel>


		

		<Panel id="RequestedBy" styleclass="Transfers_Panel_Components"  >
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="Approvals.Display.ReqBy"/>
			</Label>
			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out value="${selectedTxn.actionBy}"/>
			</Label>
		</Panel>
		
			<Panel id="RequestedBy" styleclass="Transfers_Panel_Components"  >
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="Approvals.Display.ReqDate"/>
			</Label>
			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out value="${selectedTxn.requestDate}"/>
			</Label>
		</Panel>

	

		<Panel id="line" styleclass="Transfers_Panel_Components">
			<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false"
				styleclass="ButtonPaneLBTNSepMid_Style"/>

		</Panel>



		<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="24"
			layout="horizontal" >
			<Button id="modifySingle" name="modifySingle" type="button" value="Login"
				anchor="AndroidTab_BillerRejectRemarksandTxnAuthDisplay" 
				styleclass="Button_rightGrey_TransferMain" bgimagesrc="secondary_action_grey.png">
				<mba:message key="Approvals.Btn.Biller.Reject"/>
			</Button>
			<Button id="submitSingle" name="submitSingle" type="button" value="Login"
				anchor="AndroidTab_BillerApproveRemarksandTxnAuthDisplay" 
				styleclass="Button_rightGrey_TransferMainRight" bgimagesrc="primary_action_blue.png">
			<mba:message key="Approvals.Btn.Biller.Approve"/>
			</Button>
		</Panel>
	

		

	</Panel>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>

</Viewcontainer>