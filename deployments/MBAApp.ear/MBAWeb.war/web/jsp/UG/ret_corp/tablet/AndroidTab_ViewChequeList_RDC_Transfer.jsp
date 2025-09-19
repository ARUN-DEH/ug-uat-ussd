<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_ViewChequeList_RDC_Transfer" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">

     	
		
										
				            			
				            		
										
				            			
				            		 
				           	 
								
				            			
				            		
				<Panel id="AcTransfer_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style" >

					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
							<mba:Help/>
					</Panel>

			
			
				
				
						
		<Table id="miniStatementTable" styleclass="AcopminiStmt_TBL_MainChq"  >

		 	<tHeader styleclass="AcopminiStmt_TBL_tHeader">
		 	
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLblFirst1" >
						<mba:message key="CCTransDet.DateLbl" />
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1" >
					<mba:message key="RDC.ReferenceNo" />				
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1" >
			<mba:message key="RDC.Amount" />				
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1" >
				<mba:message key="RDC.Status" />	
				</Label>
				
				
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1" >
			
				</Label>
			</tHeader>
 

			<mba:forEach items="${RDC_CHEQUE_DETAILS}" var="tranCheques"   varStatus="position">
		
			
			<tRow  styleclass="AcopminiStmt_TBL_tRow1" rowheight="48dp" valign="middle"  onclick="AndroidTab_ViewRDChequeDetails&amp;DEPOSITED_CHQ_INDEX=${position.index} ">
				
				<Label id="HeaderLabel112"  styleclass="AcopminiStmt_LBL_TableLblChq"  >
					<mba:out value="${tranCheques.submitDate}" />
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_TableLbl" >
					<mba:out value="${tranCheques.transactionId}" />
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_TableLbl" >
					<mba:out value="${tranCheques.userEnteredAmount}" />
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_TableLbl" >
				<mba:out value="${tranCheques.transactionStatus}" />
				</Label>
				
				<Image id="successimage" imagesrc="arrow.png" umeenabled="false" styleclass="TransfersSuccess_Image" />
			</tRow>
			
			</mba:forEach>
			
		</Table>

			
					


					
				
				</Panel>
		

	


	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam />
</Viewcontainer>