<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_ServiceDemandDraftBranchDetail" layout="vertical" bgimagesrc="fb_login_bg.png" pagetype="update">
    
	<!-- Right Panel bottom -->
	<Panel id="AcService_PNL_Workflow" >

		<Panel id="help" styleclass="Transfers_Panel_Components_Help">
			<mba:Help/>
		</Panel>

		<Panel id="RequestDD" styleclass="Transfers_Panel_Components">
			<Label id="AcService_IMG_DD" styleclass="ACop_LBL_ServiceHeading">
				<mba:message key="Service.Request.Req.Demand.Draft"/>
			</Label>
		</Panel>
				
		<Table id="miniStatementTable" styleclass="AcopminiStmt_TBL_Main" vscrollable="true">

			<tHeader styleclass="AcopminiStmt_TBL_tHeader">

				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLblFirst1">
					<mba:message key="Demand.Draft.Branch.Code"/>
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLblFirst">
					<mba:message key="Demand.Draft.Branch.Name"/>
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1">
					<mba:message key="Service.Request.City"/>
				</Label>
	
			</tHeader>
			
			<mba:if test="${not empty(ValueObject7)}">
				<mba:forEach items="${ValueObject7}" var="records" varStatus="position">
				
					<mba:if test="${position.count mod 2 == 0 }">
						<mba:set var="bgcolor" value="#2D2D2D"/>		
					</mba:if>
					<mba:if test="${position.count mod 2 == 1}">
						<mba:set var="bgcolor" value="#878787"/>		
					</mba:if>
					
					<tRow  styleclass="	Mails_Table_RowOne" onclick="AndroidTab_ServiceDemandDraftBranchDetail&amp;BRANCH_NAME=<mba:out value="${records.branchName}"/>&amp;BRANCH_ID=<mba:out value="${records.branchId}"/>"> 
						
						<Label id="HeaderLabel112" styleclass="Transfer_label_right_tblPnlDtata">
							<mba:out value="${records.branchId}"/>
						</Label>
						<Label id="HeaderLabel112" styleclass="Transfer_label_right_DataSubject">
							<mba:out value="${records.branchName}"/>
						</Label>
						<Label id="HeaderLabel112" styleclass="Transfer_label_right_DataSubject">
							<mba:out value="${records.city}"/>
						</Label>
</tRow>
				</mba:forEach>
			</mba:if>

		</Table>
		
		<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
		<Input type="text" id="FMB_PAGE" name="FMB_PAGE"  value="AndroidTab_ServiceDemandDraftBranchDetail" hidden="1" />
		<mba:mbparam/>
	</Panel>

</Viewcontainer>