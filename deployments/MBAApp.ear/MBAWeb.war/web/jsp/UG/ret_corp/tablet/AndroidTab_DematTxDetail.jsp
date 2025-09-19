<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_DematTxDetail" layout="vertical" bgimagesrc="fb_login_bg.png" sepspacing="0" pagetype="update">
	
	
	
	<!-- Right Bottom -->
	<!-- <Panel id="AcOpminStmt_PNL_rtBtm" width="70%" height="82.8%" left="31%" right="0" top="17.2%" bgcolor="#e8eef7" > -->
	<Panel id="AcOpdet_PNL_Workflow" styleclass="AcOpMini_PNLsty_Workflow" layout="vertical" sepspacing="0" vscrollable="true" >
		
		<Panel id="AcOpdet_PNL_Help" styleclass="HelpImg_PNL_generic" >
			<mba:Help/>
		
		</Panel>
		
		
		
		<Table id="miniStatementTable" styleclass="AcopminiStmt_TBL_MainChq"  >

		 	<tHeader styleclass="AcopminiStmt_TBL_tHeader" headerheight="48"  >
		 	
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLblFirst1" >
					<mba:message key="DematTxDet.ScripnameLabel"/>
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1" >
					<mba:message key="DematTxDet.QtyLabel"/>
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1" >
					<mba:message key="DematTxDet.DateLabel"/>
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1" >
					<mba:message key="DematTxDet.StatusLabel"/>
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1" >
					<mba:message key="DematTxDet.TypeLabel"/>
				</Label>
			</tHeader>
 

			<mba:forEach items="${ValueObject1}" var="tranDetails">
			<tRow styleclass="AcopminiStmt_TBL_tRow1" rowheight="48">
				
				<Label id="HeaderLabel112"  styleclass="AcopminiStmt_LBL_TableLbl" >
					<mba:out value="${tranDetails.scripname}"/>
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_TableLbl" >
					<mba:out value="${tranDetails.quantity}"/>
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_TableLbl" >
					<mba:out value="${tranDetails.insdate}"/>
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_TableLbl" >
					<mba:out value="${tranDetails.status}"/>
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_TableLbl" >
					<mba:out value="${tranDetails.instype}"/>
				</Label>
			</tRow>

			</mba:forEach>


		</Table>
		
				
		<Panel id="line" styleclass="Transfers_Panel_Components">
			       <Image id="AcOpdet_IMG_Page_Seperator" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" /> 
		</Panel> 
		
		
		<Panel id="AcOpdet_PNL_getStatus" styleclass="AcDem_PNL_TransHistDetail"  >
		
			<Button id="AcOptxnHistDet_BTN_GetStatus" name="AcOptxnHistDet_BTN_GetStatus" type="button" value="Login" bgimagesrc="secondary_action_grey.png"
					anchor="AndroidTab_DematTxnUrlRq"  styleclass="AcopTrans_BTN_OKMiddle"><mba:message key="DematTxDet.Button.ok"/>
			</Button>
		
		</Panel>
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>
	</Panel>
				
</Viewcontainer>
