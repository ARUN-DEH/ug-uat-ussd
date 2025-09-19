<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_TransfersViewIncomplete" layout="vertical" bgimagesrc="fb_login_bg.png" sepspacing="0" pagetype="update">
	 <!-- Right Panel bottom -->
				<Panel id="AcTransfer_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style">

					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
						<mba:Help/>
					</Panel>
					
					<mba:if test="${empty(INCOMPTXNS)}">
						<Label styleclass="ACop_LBL_accDetleft" left="4%" top="39%">
							No records to display
						</Label>
			</mba:if>
					
			<mba:if test="${not empty(INCOMPTXNS)}">
					
					
					<Table id="miniStatementTable" styleclass="AcopminiStmt_TBL_Main">

				<tHeader styleclass="AcopminiStmt_TBL_tHeader">

					<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1">
						<mba:message key="TransferSingle.ReferenceId"/>
					</Label>
					<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1">
						<mba:message key="TransferSingle.DateLabel"/>
					</Label>
					<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1">
						<mba:message key="TransferSingle.AmtLabel"/>
					</Label>
					<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1">
						<mba:message key="TransferSingle.StatusLabel"/>
					</Label>
				</tHeader>

				<mba:forEach items="${INCOMPTXNS}" var="transferList" varStatus="position" >

				<tRow styleclass="Mails_Table_RowOne" >
						
				
			
				
					<Label id="HeaderLabel112" styleclass="Transfer_label_right_table">
							<mba:out value="${transferList.referenceId}"/>
					</Label>
					
					<Label id="HeaderLabel112" styleclass="Transfer_label_right_table">
						<mba:out value="${transferList.txnDate}"/>
					</Label>
					<Label id="HeaderLabel112" styleclass="Transfer_label_right_DataSubject">
						<mba:out value="${transferList.txnAmount}"/>
					</Label>
					<Label id="HeaderLabel112" styleclass="Transfer_label_right_DataSubject">
						<mba:out value="${transferList.txnStatus}"/>
					</Label>	
											
				</tRow>
				</mba:forEach>
			</Table>
			
			</mba:if>
			
			
			
				
				
				
			<Panel id="ButtonPanel"  styleclass="TransfersButton_Panel" sepspacing="0" >
						<Button id="ButtonOK" name="ButtonOK" type="button" value="ButtonOK" bgimagesrc="primary_action_blue.png" anchor="AndroidTab_TransfersViewDisp&amp;menuId=VSCHFT&amp;TabValue=TXNVIEW&amp;CREDIT_ACCOUNT=0&amp;DUMMY_TXN_TYPE=<mba:out value="${DUMMY_TXN_TYPE}"/>&amp;CLICKED=TXN&amp;TXN_TYPE=<mba:out value="${TXN_TYPE}"/>"  styleclass="Transfer_BlueButton_Ok">
							<mba:message key="TransferSingle.Button.ok"/>
						</Button>
				</Panel>

					
	
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>
	
	</Panel>

</Viewcontainer>
