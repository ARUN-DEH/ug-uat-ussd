<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_TransactionDetails" layout="vertical"  bgimagesrc="fb_login_bg.png" pagetype="update">

<mba:set var="selectedTxn" value="${APPROVALTXNS[txnIndex]}"></mba:set>
<mba:set var="txnDet" value="${TXNDET}"></mba:set>

	<Panel id="AcMails_PNL_Workflow"  sepspacing="0">


		<Panel id="help" styleclass="Transfers_Panel_Components_Help">
			<mba:Help/>
		</Panel>


		<Panel id="from" styleclass="Transfers_Panel_Components">

			<Label styleclass="ACop_LBL_accDetleft"><mba:message key="Approvals.Display.txn.RefId"/></Label>

			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out value="${selectedTxn.refId}"/>
			</Label>
			 

		</Panel>
		<Panel id="to" styleclass="Transfers_Panel_Components">

			<Label styleclass="ACop_LBL_accDetleft"><mba:message key="Approvals.Display.txn.Date"/></Label>

			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out value="${selectedTxn.txnDate}"/>
			</Label>


		</Panel>

		<Panel id="amount" styleclass="Transfers_Panel_Components">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="Approvals.Display.txn.Amount"/>
			</Label>

			<Label styleclass="ACop_LBL_accDetRightTransfer">
			<mba:out value="${selectedTxn.amount}"/>
			</Label>

		</Panel>


		<Panel id="date" styleclass="Transfers_Panel_Components">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="Approvals.Display.txn.NoEntries"/>
			</Label>

			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out value="${selectedTxn.entries}"/>
			</Label>

		</Panel>


		

		<Panel id="remarks" styleclass="Transfers_Panel_Components"  >
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="Approvals.Display.txn.EntryId"/>
			</Label>
			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out value="${txnDet.entryId}"/>
			</Label>
		</Panel>

	


 <Panel id="Txncurrency" styleclass="Transfers_Panel_Components">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="Approvals.Display.txn.InitAcc"/>
			</Label>

			<Label styleclass="ACop_LBL_accDetRightTransfer">
			<mba:out value="${txnDet.initorAccount}" entity="ACCOUNTID"/>
			</Label>
		</Panel>

<mba:choose>
	<mba:when test="${selectedTxn.transType eq 'XFR'}">
		<Panel id="ExRate" styleclass="Transfers_Panel_Components">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="Approvals.Display.txn.DestAcc"/>
			</Label>

			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out value="${txnDet.destId}" entity="ACCOUNTID"/>
			</Label>
		</Panel>
	</mba:when>
	<mba:otherwise>
	<Panel id="ExRate" styleclass="Transfers_Panel_Components">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="Approvals.Display.txn.Cptyname"/>
			</Label>

			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out value="${txnDet.destDetail}"/>
			</Label>
		</Panel>
		</mba:otherwise>
		</mba:choose>
		
		<Panel id="remarks" styleclass="Transfers_Panel_Components"  >
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="Approvals.Display.txn.MarkStop"/>
			</Label>
			<Label styleclass="ACop_LBL_accDetRightTransfer">
				<mba:out value="${txnDet.markedForStopStats}"/>
			</Label>
		</Panel>

		<Panel id="line" styleclass="Transfers_Panel_Components">
			<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false"
				styleclass="ButtonPaneLBTNSepMid_Style"/>

		</Panel>



		<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="24"
			layout="horizontal" >
			<Button id="modifySingle" type="button" value="Login" name="modifySingle"
				anchor="AndroidTab_TxnReject" 
				styleclass="Button_rightGrey_TransferMain" bgimagesrc="secondary_action_grey.png">
				<mba:message key="Approvals.Btn.txn.Reject"/>
			</Button>
			<Button id="submitSingle" type="button" value="Login" name="submitSingle"
				anchor="AndroidTab_TxnApprove" 
				styleclass="Button_rightGrey_TransferMainRight" bgimagesrc="primary_action_blue.png">
			<mba:message key="Approvals.Btn.txn.Approve"/>
			</Button>
		</Panel>


	</Panel>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>

</Viewcontainer>
