<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_eStatementContinue" layout="vertical" bgimagesrc="fb_login_bg.png" sepspacing="0" pagetype="update">



<!-- Right Panel bottom -->
		<Panel id="AcTransfer_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style">
				
				

<Panel id="help" styleclass="Transfers_Panel_Components_Help">
			<mba:Help/>
		</Panel>
					
					
					<Table id="miniStatementTable" styleclass="AcopminiStmt_TBL_MainChq"  >

		 	<tHeader styleclass="AcopminiStmt_TBL_tHeader">
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLblFirst1" >
					<mba:message key="eStatement.statement" />
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1" >
			<mba:message key="eStatement.fromDate" /> 
				</Label>
					<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1" >
		<mba:message key="eStatement.toDate" /> 	
				</Label>
				
			</tHeader>
 

			<mba:forEach items="${ValueObject4}" var="eStatements" varStatus="position">
			
			
			<tRow  styleclass="AcopminiStmt_TBL_tRow1" rowheight="48dp" valign="middle" >
			
			   <Hyperlink id="FogotPassword" name="FogotPassword" href="AndroidTab_EStatementDownloadSuccess&fileObjectID=<mba:out value="${eStatements.objectId}" />&File_Name=<mba:out value="${position.index}" />"
                            styleclass="AcopminiStmt_LBL_TableLblChq"  ><mba:out value="${eStatements.fileName}"/></Hyperlink>
				
				<Label id="HeaderLabel112"  styleclass="AcopminiStmt_LBL_TableLbl"  >
					<mba:out value="${eStatements.stmtFromDate}"/>
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_TableLbl" >
				<mba:out value="${eStatements.stmtToDate}"/>
				</Label>
				
			</tRow>
			</mba:forEach>
			

		</Table>
					
					
				
				</Panel>
		












	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>

</Viewcontainer>