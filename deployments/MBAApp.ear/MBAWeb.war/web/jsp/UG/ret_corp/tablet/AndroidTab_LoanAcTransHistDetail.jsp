<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_LoanAcTransHistDetail" layout="vertical" bgimagesrc="fb_login_bg.png" sepspacing="0" pagetype="update">
	
	
	
	<!-- Right Bottom -->
	<Panel id="AcOpdet_PNL_Workflow" styleclass="AcopTransDet_PNL_main"  sepspacing="0" layout="vertical" vscrollable="true" >
		
		
		<Panel id="AcOpdet_PNL_Help"  styleclass="HelpImg_PNL_generic" >
		
			<mba:Help/>
		</Panel>
		
		<Panel id="AcOpdet_PNL_TransList" styleclass="AcOpMinistmy_PNL_textGen">		
					
			<Label id="AcOpdet_LBL_TransList" styleclass="ACop_LBL_accTransLeftBold"  >
				<mba:message key="AcTransHistDet.TransListLbl"/>
			</Label>
			
		</Panel>
		
		<Table id="miniStatementTable" styleclass="AcopminiStmt_TBL_MainChq"  >
		 	<tHeader styleclass="AcopminiStmt_TBL_tHeader">
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLblFirst1" >
					<mba:message key="AcTransHistDet.DateLbl"/>
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1" >
					<mba:message key="AcTransHistDet.DescLbl"/>
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1" >
					<mba:message key="AcTransHistDet.CrDrLbl"/>
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1" >
					<mba:message key="AcTransHistDet.AmountLbl"/>
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1" >
					
				</Label>
			</tHeader>
 <mba:set var="noOfrecs" value="${cfn:length(LON_TXN_HISTORY)}"></mba:set>
				
			<mba:forEach items="${LON_TXN_HISTORY}" var="TransHistoryArray" varStatus="loop">

			<tRow  styleclass="AcopminiStmt_TBL_tRow1"  onclick="AndroidTab_LoanAcTransHistStatementDetails&amp;SELECT_ID=<mba:out value="${loop.index}"/>&amp;noOfrecs=${noOfrecs} ">
				
				<Label id="HeaderLabel112"  styleclass="AcopminiStmt_LBL_TableLblChq" >
					<mba:out value="${TransHistoryArray.txnDate}"/>
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_TableLbl" >
					<mba:out value="${TransHistoryArray.transRemarks}"/>
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_TableLbl" >
					<mba:out value="${TransHistoryArray.amtType}"/>
				</Label>
				<mba:choose>

				<mba:when test="${TransHistoryArray.amtType eq 'CR'}">
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_TableLblGreen" >
					<mba:out value="${TransHistoryArray.amount}"/>
				</Label>
				</mba:when>

				<mba:otherwise>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_TableLblRed" >
					<mba:out value="${TransHistoryArray.amount}"/>
				</Label>
				</mba:otherwise>

				</mba:choose>
				<Image id="successimage" imagesrc="arrow.png" umeenabled="false" styleclass="TransfersSuccess_Image" />
			</tRow>

			</mba:forEach>

		</Table>
		
				
		<Panel id="line" styleclass="Transfers_Panel_Components">
			       <Image id="AcOpdet_IMG_Page_Seperator" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" /> 
		</Panel> 
		
		
		<Panel id="AcOpdet_PNL_GetStatus" styleclass="AcDem_PNL_TransHistDetail"  >
		
			<Button id="AcOptxnHistDet_BTN_GetStatus" name="AcOptxnHistDet_BTN_GetStatus" type="button" value="Login" bgimagesrc="secondary_action_grey.png"
					anchor="AndroidTab_LoanAccountTransactionHistoryCriteriaRq&amp;TabValue=TXNHIST"  styleclass="AcopTrans_BTN_OKMiddle">
					<mba:message key="AcTransHistDet.Button.Ok"/>
			</Button>
		
		</Panel>
		
		<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
		<mba:mbparam/>	
			
			
	</Panel>
	
	
				
</Viewcontainer>

