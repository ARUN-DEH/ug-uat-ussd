<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_TransactionApprovalsFtPmt" layout="vertical"  bgimagesrc="fb_login_bg.png" pagetype="update">



	<!-- Right Panel bottom -->
				<Panel id="AcMails_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style_new">
					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
					<mba:Help/>
				</Panel>

			<mba:choose>
				<mba:when test="${empty(APPROVALTXNS)}">
						<Label id="successMsg"  styleclass="TransfersSuccess_Label"   >
							<mba:out name="SUCCESS_MESSAGE" object="cache"/>
						</Label>
				</mba:when>

			<mba:otherwise>
				<Table id="miniStatementTable" styleclass="AcopminiStmt_TBL_Main_New">

						<tHeader styleclass="AcopminiStmt_TBL_tHeader" >
							<Panel sepspacing="0">							
							<Label id="HeaderLabel112" styleclass="LBL_tHeaderLblFirst_new" valign="middle">
							<mba:message key="Approvals.Display.RefId"/>
							</Label>
							</Panel>
							<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1">
								<mba:message key="Approvals.Display.Date"/>
							</Label>
							<Panel  sepspacing="0">
							<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl3">
								<mba:message key="Approvals.Display.Amt"/>
							</Label>
							
							</Panel>
						</tHeader>


					<mba:forEach items="${APPROVALTXNS}" var="txn" varStatus="position">
						<tRow styleclass="Mails_Table_RowOne" onclick="AndroidTab_TransactionDetails&amp;txnIndex=<mba:out value="${position.index}"/>">						
												
							<Label id="HeaderLabel112" styleclass="Transfer_label_right_DataSubjectnew" >
								<mba:out value="${txn.refId}"/>
							</Label>
							
							
							<Label id="HeaderLabel112" styleclass="Transfer_label_right_DataSubjectnew"
								>
								<mba:out value="${txn.txnDate}"/>
							</Label>
							
							<Label id="HeaderLabel112" styleclass="Transfer_label_right_DataSubjectnew"
								>
								<mba:out value="${txn.amount}"/>
							</Label>
							
						</tRow>
				</mba:forEach>
						
					</Table>					
		</mba:otherwise>
		</mba:choose>
				</Panel>

	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>

</Viewcontainer>
