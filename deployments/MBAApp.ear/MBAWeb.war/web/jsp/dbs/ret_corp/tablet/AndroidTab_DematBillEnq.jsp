<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_DematBillEnq" layout="vertical" bgimagesrc="fb_login_bg.png" sepspacing="0" pagetype="update">
	
	
	<!-- Right Bottom -->
	<!-- <Panel id="AcOpminStmt_PNL_rtBtm" width="70%" height="82.8%" left="31%" right="0" top="17.2%" bgcolor="#e8eef7" > -->
	
	<Panel id="AcOpdet_PNL_Workflow" styleclass="AcOpMini_PNLsty_Workflow" layout="vertical" sepspacing="0" vscrollable="true" >
		
		<Panel id="AcOpdet_PNL_Help" styleclass="HelpImg_PNL_generic" >
			<mba:Help/>
		
		</Panel>
		
		
		
		<Table id="miniStatementTable" styleclass="AcopminiStmt_TBL_MainChq"  >

		 	<tHeader styleclass="AcopminiStmt_TBL_tHeader" headerheight="48" >
		 	
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLblFirst1" >
					<mba:message key="DematBill.BillNoLabel"/>
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1" >
					<mba:message key="DematBill.BillDateLabel"/>
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1" >
					<mba:message key="DematBill.FromDateLabel"/>
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1" >
					<mba:message key="DematBill.ToDateLabel"/>
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1" >
					<mba:message key="DematBill.AmtLabel"/> (INR)
				</Label>
			</tHeader>
 
			<mba:forEach items="${BILL_DETAILS}" var="billDetails">

			<tRow  styleclass="AcopminiStmt_TBL_tRow1" rowheight="48" >
				
				<Label id="HeaderLabel112"  styleclass="AcopminiStmt_LBL_TableLbl" >
					<mba:out value="${billDetails.billNo}"/>
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_TableLbl" >
					<mba:out value="${billDetails.billDate}"/>
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_TableLbl" >
					<mba:out value="${billDetails.fromDate}"/>
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_TableLbl" >
					<mba:out value="${billDetails.toDate}"/>
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_TableLbl" >
					<mba:out value="${billDetails.amount}"/>
				</Label>
			</tRow>
			
			</mba:forEach>
			
			
			
		</Table>
		
		<Panel id="line" styleclass="Transfers_Panel_Components">
			<Image id="IMG_Page_Seperator" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" /> 
		</Panel> 
		
		
		<Input type="text" id="FMB_PAGE" name="FMB_PAGE" value="AndroidTab_DematBillEnq" hidden="1" />
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>
	</Panel>
	
	

</Viewcontainer>
