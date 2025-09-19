<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_ChequesEnqDetClk" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">
	<!-- Right Panel bottom -->
	<Panel id="AcTransfer_PNL_Workflow" >
		<!-- Right Bottom -->
			<Panel id="PNL_Help" styleclass="HelpImg_PNL_generic">
				<mba:Help/>
			</Panel>
			<Panel id="AcTransfer_PNL_ChequeInfo" styleclass="AcOpMinistmy_PNL_textGen" layout="horizontal" sepspacing="5">		    
			    
					<Label id="AcTransfer_LBL_AccountNbr" styleclass="ACop_LBL_accTransLeftBold">
						<mba:message key="Cheques.ChqEnq.AccountNbr"/>
					</Label>					
					<Label id="AcTransfer_LBL_AccountID" styleclass="ACop_LBL_accTransNormal">								
						<mba:out name="OPERATIVEACCOUNTID" object="cache" entity="ACCOUNTID" />
					</Label>
					<Label id="AcTransfer_LBL_From" styleclass="ACop_LBL_accTransLeftBold">
						<mba:message key="Cheques.ChqEnq.FromLbl"/>
					</Label>
					<Label id="AcTransfer_LBL_FROM_DATE" styleclass="ACop_LBL_accTransNormal">
						<mba:out name="FROM_DATE" object="cache" />
					</Label>
					<Label id="AcTransfer_LBL_To" styleclass="ACop_LBL_accTransLeftBold">
						<mba:message key="Cheques.ChqEnq.ToLbl"/>
					</Label>
					<Label id="AcTransfer_LBL_TO_DATE" styleclass="ACop_LBL_accTransNormal">
						<mba:out name="TO_DATE" object="cache" />
					</Label>
			</Panel>
			


			<Table id="miniStatementTable" styleclass="AcopminiStmt_TBL_MainChq">
				<tHeader styleclass="AcopminiStmt_TBL_tHeader" >
					<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLblFirst1">
						<mba:message key="Cheques.ChqEnq.ChqEnqLbl"/>
					</Label>
					<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1">
						<mba:message key="Cheques.ChqEnq.ChqStausLbl"/>					
					</Label>
					<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1">
							<mba:message key="View.CheckImage"/>				
					</Label>
				</tHeader>
				<mba:forEach items="${ValueObject3}" var="chequeLeaf" varStatus="loop">
				<tRow styleclass="AcopminiStmt_TBL_tRow1"  >				
					<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_TableLblChq">
					<mba:out value="${chequeLeaf.chequeNumber}"/>
					</Label>
					<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_TableLbl">
					<mba:out value="${chequeLeaf.status}"/>
					</Label>									
							<mba:choose>
						<mba:when test="${cfn:contains(chequeLeaf.statusCode,CHQ_STATUS_IMG)}">
							<mba:menuAccess menuid="CMSDS">
							<Button id="ImageLink1" name="ImageLink1" type="button" value="ChequeInq" bgimagesrc="cheques_icon.png" anchor="AndroidTab_ChequeImage&amp;CHQ=${loop.index}" styleclass="Button_viewchq">
							</Button>
								</mba:menuAccess>
						</mba:when>
					</mba:choose>									
				</tRow>	
				</mba:forEach>			
			</Table>
			<mba:fpmtc property="IMG_URL" fileName="mBanking.properties"/>
			<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
			<mba:mbparam/>
		</Panel>
</Viewcontainer>
