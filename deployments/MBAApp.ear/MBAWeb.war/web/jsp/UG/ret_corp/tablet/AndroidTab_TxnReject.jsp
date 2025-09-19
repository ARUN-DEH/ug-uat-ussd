<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_TxnReject" layout="vertical"
	bgimagesrc="fb_login_bg.png" pagetype="update">

				<!-- Right Panel bottom -->
				<Panel id="AcMails_PNL_Workflow" layout="vertical"
					vscrollable="true" styleclass="RightMainPaneL_Style" sepspacing="0">

					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
						<mba:Help/>
					</Panel>

				<mba:set var="selectedRule" value="${TXNRULE}"></mba:set>

					<Panel id="ApplicableRule" styleclass="Transfers_Panel_Components">

						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="Approvals.Display.txn.Rule"/>
						</Label>
						<Label styleclass="ACop_LBL_accDetRightTransfer" left="35%">
							<mba:out value="${selectedRule.ruleAuthority}"/>
						</Label>

					</Panel>
					
					

					<Panel id="ApplicableRule" styleclass="Transfers_Panel_Components">

						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="Approvals.Display.txn.Approvers"/>
						</Label>
						<Label styleclass="ACop_LBL_accDetRightTransfer" left="35%">
							<mba:out value="${selectedRule.approvalHistory}"/>
						</Label>

					</Panel>
					

					<Panel id="remarks" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="Approvals.txt.txn.Remarks"/>
						</Label>
						<Input id="RemarksText" name="RemarksText" type="text" styleclass="BP_Text_right_Transfer" />
					</Panel>

					<Panel id="line" styleclass="Transfers_Panel_Components">
						<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false"
							styleclass="ButtonPaneLBTNSepMid_Style" />

					</Panel>
					
					<mba:authorization/>

					
					<Panel id="buttons" styleclass="Transfers_Panel_Components"
						sepspacing="0" layout="horizontal">
						
						<mba:choose>
					<mba:when test="${CLICKED eq 'FTAPP' or CLICKED eq 'FT'}">
						<Button id="reset" type="button" value="Login" name="reset"
							anchor="AndroidTab_Approvals&amp;TransactionType=XFR&amp;CLICKED=FTAPP&amp;menuId=CAPPQ" styleclass="Button_rightGrey_TransferMain"
							bgimagesrc="secondary_action_grey.png">
							<mba:message key="Approvals.Btn.txn.Cancel"/>
						</Button>
						</mba:when>
						<mba:otherwise>
						<Button id="cancel" type="button" value="cancel" name="cancel"
							anchor="AndroidTab_Approvals&amp;TransactionType=PMT&amp;CLICKED=PMTAPP&amp;menuId=CAPPQ" styleclass="Button_rightGrey_TransferMain"
							bgimagesrc="secondary_action_grey.png">
							<mba:message key="Approvals.Btn.txn.Cancel"/>
						</Button>
						</mba:otherwise>
						</mba:choose>
						
						
						
						<Button id="Reject" name="Reject" type="submit" value="Reject"
							anchor="AndroidTab_TxnApproveRejectSuccess" styleclass="Button_rightGrey_TransferMainRight"
							bgimagesrc="primary_action_blue.png">
							<mba:message key="Approvals.Btn.txn.Submit"/>
						</Button>
					</Panel>

				</Panel>
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>
</Viewcontainer>
