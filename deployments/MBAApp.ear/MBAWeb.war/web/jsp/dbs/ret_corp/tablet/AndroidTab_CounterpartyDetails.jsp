<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_CounterpartyDetails" layout="vertical"  bgimagesrc="fb_login_bg.png" pagetype="update">

<mba:set var="selectedTxn" value="${REGCPTYTXNS[txnIndex]}"></mba:set>

	<Panel id="AcMails_PNL_Workflow"  sepspacing="0">


		<Panel id="help" styleclass="Transfers_Panel_Components_Help">
			<mba:Help/>
		</Panel>


		<Panel id="id" styleclass="Transfers_Panel_Components">

			<Label styleclass="ACop_LBL_accDetleft"><mba:message key="Approvals.Display.Cpty.Cptyid"/></Label>

			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out value="${selectedTxn.cptyId}"/>
			</Label>
			 

		</Panel>
		<Panel id="name" styleclass="Transfers_Panel_Components">

			<Label styleclass="ACop_LBL_accDetleft"><mba:message key="Approvals.Display.Cpty.Cptyname"/></Label>

			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out value="${selectedTxn.cptyName}"/>
			</Label>


		</Panel>

		<Panel id="nickname" styleclass="Transfers_Panel_Components">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="Approvals.Display.Cpty.CptyNickname"/>
			</Label>

			<Label styleclass="ACop_LBL_accDetRightTransfer">
			<mba:out value="${selectedTxn.cptyNickname}"/>
			</Label>

		</Panel>


		<Panel id="reqtype" styleclass="Transfers_Panel_Components">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="Approvals.Display.Cpty.ReqType"/>
			</Label>

			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out value="${selectedTxn.funcCode}"/>
			</Label>

		</Panel>


		

		<Panel id="reqby" styleclass="Transfers_Panel_Components"  >
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="Approvals.Display.Cpty.ReqBy"/>
			</Label>
			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out value="${selectedTxn.actionBy}"/>
			</Label>
		</Panel>
		
		<Panel id="date" styleclass="Transfers_Panel_Components"  >
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="Approvals.Display.Cpty.ReqDate"/>
			</Label>
			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out value="${selectedTxn.creationTime}"/>
			</Label>
		</Panel>

		<Panel id="line" styleclass="Transfers_Panel_Components">
			<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false"
				styleclass="ButtonPaneLBTNSepMid_Style"/>

		</Panel>



		<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="24"
			layout="horizontal" >
			<Button id="CptyRejectRq" type="button" value="CptyRejectRq" name="CptyRejectRq"
				anchor="AndroidTab_CptyRejectRemarksandTxnAuthDisplay" 
				styleclass="Button_rightGrey_TransferMain" bgimagesrc="secondary_action_grey.png">
				<mba:message key="Approvals.Btn.Cpty.Reject"/>
			</Button>
			<Button id="CptyApproveRq" type="button" value="CptyApproveRq" name="CptyApproveRq"
				anchor="AndroidTab_CptyApproveRemarksandTxnAuthDisplay" 
				styleclass="Button_rightGrey_TransferMainRight" bgimagesrc="primary_action_blue.png">
			<mba:message key="Approvals.Btn.Cpty.Approve"/>
			</Button>
		</Panel>


	</Panel>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>

</Viewcontainer>
