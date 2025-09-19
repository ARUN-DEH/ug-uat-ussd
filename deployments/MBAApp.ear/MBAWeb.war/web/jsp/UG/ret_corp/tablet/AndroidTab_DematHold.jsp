<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_DematHold" layout="vertical" bgimagesrc="fb_login_bg.png" sepspacing="0" pagetype="update">
	
	
	
	<Panel id="AcOpdet_PNL_Workflow"   styleclass="AcOpMini_PNLsty_Workflow" layout="vertical" sepspacing="0" vscrollable="true" >
		
		<Panel id="AcOpdet_PNL_Help" styleclass="HelpImg_PNL_generic" >
			<mba:Help/>
		</Panel>
		
		
		<Table id="AcDem_ViewDetailTable" styleclass="AcopminiStmt_TBL_Main"  >

		 	<tHeader styleclass="AcopminiStmt_TBL_tHeader" headerheight="48" >
		 	
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLblFirst" >
					ISIN
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1" >
					Company Name
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1" >
					Scrip Name
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1" >
					Face Value
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1" >
					Status
				</Label>
			</tHeader>
 

			<mba:forEach items="${ValueObject7}" var="ISINInquiryVO">
			<tRow styleclass="AcopminiStmt_TBL_tRow1" rowheight="48" >
				
				<Label id="HeaderLabel112"  styleclass="AcopminiStmt_LBL_TableLbl" >
					<mba:out value="${ISINInquiryVO.isinNo}"/>
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_TableLbl" >
					<mba:out value="${ISINInquiryVO.compName}"/>
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_TableLbl" >
					<mba:out value="${ISINInquiryVO.scripName}"/>
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_TableLbl" >
					<mba:out value="${ISINInquiryVO.faceVal}"/>
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_TableLbl" >
					<mba:out value="${ISINInquiryVO.isinStatus}"/>
				</Label>
			</tRow>
			</mba:forEach>
			

		</Table>
		
		
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>
	</Panel>
	
	
				
</Viewcontainer>



