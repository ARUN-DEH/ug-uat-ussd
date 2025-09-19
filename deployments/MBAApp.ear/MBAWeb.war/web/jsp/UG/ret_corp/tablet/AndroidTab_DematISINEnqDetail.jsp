<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_DematISINEnqDetail" layout="vertical" bgimagesrc="fb_login_bg.png" sepspacing="0" pagetype="update">
	
	
	
	<!-- Right Bottom -->
	<!-- <Panel id="AcOpminStmt_PNL_rtBtm" width="70%" height="82.8%" left="31%" right="0" top="17.2%" bgcolor="#e8eef7" > -->
	<Panel id="AcOpdet_PNL_Workflow" styleclass="AcOpMini_PNLsty_Workflow" layout="vertical" sepspacing="0" vscrollable="true" >
		
		<Panel id="AcOpminStmt_PNL_Help" styleclass="HelpImg_PNL_generic" >
			<mba:Help/>
		</Panel>
		
		
		
		<Table id="miniStatementTable" styleclass="AcopminiStmt_TBL_MainChq"  >

		 	<tHeader styleclass="AcopminiStmt_TBL_tHeader" headerheight="48" >
		 	
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLblFirst1" >
					<mba:message key="DematIsinEnqDet.IsinLabel"/>
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1" >
					<mba:message key="DematIsinEnqDet.cmpnameLabel"/>
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1" >
					<mba:message key="DematIsinEnqDet.scripnameLabel"/>
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1" >
					<mba:message key="DematIsinEnqDet.facevalLabel"/>
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1" >
					<mba:message key="DematIsinEnqDet.statusLabel"/>
				</Label>
			</tHeader>
 

			<mba:forEach items="${DEMATISININQUIRY}" var="isinDetails">
			<tRow  styleclass="AcopminiStmt_TBL_tRow1" rowheight="48">
				
				<Hyperlink id="AndroidTab_DematHoldISIN" href="AndroidTab_DematHoldISIN&amp;ISININPUTLK=<mba:out value="${isinDetails.isinNo}"/>" styleclass="AcopminiStmt_LBL_TableLbl" >
					<mba:out value="${isinDetails.isinNo}"/>
				</Hyperlink>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_TableLbl" >
					<mba:out value="${isinDetails.compName}"/>
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_TableLbl" >
					<mba:out value="${isinDetails.scripName}"/>
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_TableLbl" >
					<mba:out value="${isinDetails.faceVal}"/>
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_TableLbl" >
					<mba:out value="${isinDetails.isinStatus}"/>
				</Label>
			</tRow>
			</mba:forEach>	
			

		</Table>
		
				
		<Panel id="line" styleclass="Transfers_Panel_Components">
			       <Image id="AcOpminStmt_IMG_Page_Seperator" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" /> 
		</Panel> 
		
		
		<Panel id="AcOpminStmt_PNL_GetStatus" styleclass="AcDem_PNL_TransHistDetail"  >
		
			<Button id="AcOptxnHistDet_BTN_GetStatus" name="AcOptxnHistDet_BTN_GetStatus" type="button" value="Login" bgimagesrc="secondary_action_grey.png"
					anchor="AndroidTab_DematViewHoldUrlRq&amp;DRPDWN_AccountNumber=0&amp;TYPE=DEM"  styleclass="AcopTrans_BTN_OKMiddle"><mba:message key="DematIsinEnqDet.Button.ok"/>
			</Button>
		
		</Panel>
		
		<Input type="text" id="FMB_PAGE" name="FMB_PAGE" value="AndroidTab_DematISINEnqDetail" hidden="1" />

	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>
	</Panel>
	
	
				
</Viewcontainer>
