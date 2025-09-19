<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_ChequesEnqDet" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">
	<!-- Right Panel bottom -->
	<Panel id="AcTransfer_PNL_Workflow" >
		<!-- Right Bottom -->

			<Panel id="AcTransfer_PNL_Help" styleclass="HelpImg_PNL_generic">
				<mba:Help/>
			</Panel>
			
			<Panel id="AcTransfer_PNL_FROM_TO_Account" styleclass="AcOpMinistmy_PNL_textGen" layout="horizontal" sepspacing="5">
				
					<Label id="AcTransfer_LBL_AccountNbr" styleclass="ACop_LBL_accTransLeftBold">
						<mba:message key="Cheques.ChqEnq.AccountNbr"/>
					</Label>					
					<Label id="AcTransfer_LBL_ACCOUNTID" styleclass="ACop_LBL_accTransNormal">
						<mba:out name="OPERATIVEACCOUNTID" object="cache" entity="ACCOUNTID" />
					</Label>
					<Label id="AcTransfer_LBL_From" styleclass="ACop_LBL_accTransLeftBold">
						<mba:message key="Cheques.ChqEnq.FromLbl"/>
					</Label>
					<Label id="AcTransfer_LBL_From_Date" styleclass="ACop_LBL_accTransNormal">
						<mba:out name="FROM_DATE" object="cache" />
					</Label>
					<Label id="AcTransfer_LBL_TO" styleclass="ACop_LBL_accTransLeftBold">
						<mba:message key="Cheques.ChqEnq.ToLbl"/>
					</Label>
					<Label id="AcTransfer_LBL_TO_Date" styleclass="ACop_LBL_accTransNormal">
						<mba:out name="TO_DATE" object="cache" />
					</Label>
			
			</Panel>

			<Panel id="Enquiry" styleclass="Transfers_Panel_Components_Grey">
						<Label id="AcTransfer_LBL_ChqEnquiry" styleclass="ACop_LBL_ChequesHeading1">
							<mba:message key="Cheques.ChqEnq.ChqEnquiryLbl"/>							
						</Label>
			</Panel>
			<Table id="miniStatementTable" styleclass="AcopminiStmt_TBL_MainChq">
				<tHeader styleclass="AcopminiStmt_TBL_tHeader">
					<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLblFirst1">
						<mba:message key="Cheques.ChqEnq.ChqstartingLbl"/>						
					</Label>
					<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1">
						<mba:message key="Cheques.ChqEnq.NbrofLeavesLbl"/>							
					</Label>
				</tHeader>			
				<mba:forEach items="${ValueObject2}" var="cheque" varStatus="loop">	
					<tRow styleclass="AcopminiStmt_TBL_tRow1" rowheight="48" onclick="AndroidTab_ChequesEnqDetClkRq&amp;chequeStartingNumber=<mba:out value="${cheque.chequeStartingNumber}"/>&amp;numberOfLeaves=<mba:out value="${cheque.numberOfLeaves}"/>"  >										
						<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_TableLblChq">						
							<mba:out value="${cheque.chequeStartingNumber}"/>
						</Label>
											
						<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_TableLbl">						
							<mba:out value="${cheque.numberOfLeaves}"/>
						</Label>					
					</tRow>	
				</mba:forEach>			
			</Table>
		</Panel>
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
<mba:mbparam/>
</Viewcontainer>
