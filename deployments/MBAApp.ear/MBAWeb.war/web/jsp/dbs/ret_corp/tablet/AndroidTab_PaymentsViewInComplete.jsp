<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_PaymentsViewInComplete" layout="vertical" bgimagesrc="fb_login_bg.png" sepspacing="0" pagetype="update">
	 <!-- Right Panel bottom -->
				<Panel id="AcTransfer_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style">

					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
					<mba:Help/>
					</Panel>
					
					
					<Table id="miniStatementTable" styleclass="AcopminiStmt_TBL_Main_New" vscrollable="true">

				<tHeader styleclass="AcopminiStmt_TBL_tHeader">
					<Label id="HeaderLabel112" styleclass="tHeaderLblFirst_new" valign="middle">
						<mba:message key="ViewInCompPmt.RefIdlabel" />
					</Label>
					<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1">
						<mba:message key="ViewInCompPmt.Fromlabel" />
					</Label>
					<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1">
						<mba:message key="ViewInCompPmt.Tolabel" />
					</Label>
					<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1">
						<mba:message key="ViewInCompPmt.Datelabel" />
					</Label>
					<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1">
						<mba:message key="ViewInCompPmt.Amtlabel" />
					</Label>
					<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1">
						<mba:message key="ViewInCompPmt.Statuslabel" />
					</Label>
				</tHeader>

				<mba:forEach items="${INCOMPTXNS}" var="transferList" varStatus="position" >

				<tRow styleclass="Mails_Table_RowOne" >
						
				
					<Label id="HeaderLabel112" styleclass="Transfer_label_right_DataSubject">
							<mba:out value="${transferList.referenceId}"/>
					</Label>
				
					<Label id="HeaderLabel112" styleclass="Transfer_label_right_DataSubject">
							<mba:out name="INITOR_ID" object="cache" entity="ACCOUNTID"/>
					</Label>
					
					<Label id="HeaderLabel112" styleclass="Transfer_label_right_DataSubject">
						<mba:out value="${BILLER_LIST_DETAILS[CREDIT_ACCOUNT].billerNickName}" />
					</Label>
					<Label id="HeaderLabel112" styleclass="Transfer_label_right_DataSubject">
						<mba:out value="${transferList.txnDate}"/>
					</Label>
					<Label id="HeaderLabel112" styleclass="Transfer_label_right_DataSubject">
						<mba:out value="${transferList.amountWithCurr}"/>
					</Label>	
					<Label id="HeaderLabel112" styleclass="Transfer_label_right_DataSubject">
						<mba:out value="${transferList.txnStatus}"/>
					</Label>						
				</tRow>
				</mba:forEach>
			</Table>
			
			
			<Panel id="ButtonPanel"  styleclass="TransfersButton_Panel" sepspacing="0" >
						<Button id="ButtonOK" name="ButtonOK" type="button" value="ButtonOK" bgimagesrc="primary_action_blue.png" anchor="AndroidTab_PaymentViewUrl&amp;menuId=VSRPMT&amp;CLICKED=PMT&amp;CREDIT_ACCOUNT=0"  styleclass="Transfer_BlueButton_Ok">
							<mba:message key="PaymentSingle.Button.ok"/>
						</Button>
				</Panel>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>
	
	</Panel>

</Viewcontainer>
