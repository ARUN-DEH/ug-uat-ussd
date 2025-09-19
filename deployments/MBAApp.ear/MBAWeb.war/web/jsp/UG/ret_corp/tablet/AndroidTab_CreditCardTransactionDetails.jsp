<%@ include file="CommonInclude.jsp" %>


<Viewcontainer id="AndroidTab_CreditCardTransactionDetails" layout="vertical" bgimagesrc="fb_login_bg.png" sepspacing="0" pagetype="update">
	
	
	
	<!-- Right Panel bottom -->
				<Panel id="AcOpdet_PNL_Workflow" styleclass="AcOpMini_PNLsty_Workflow" layout="vertical" sepspacing="0" vscrollable="true" >
		
		<Panel id="AcOpdet_PNL_Help" styleclass="HelpImg_PNL_generic" >
			<mba:Help/>
		</Panel>
		
		<Panel id="AcOpdet_PNL_TransactionList" styleclass="AcOpMinistmy_PNL_textGen"  layout="horizontal">
		
			<Panel id="AcOpdet_PNL_Transaction" styleclass="AcOpMinistmy_PNL_textGenLeft"  >			
				<Label id="AcOpdet_LBL_TransactionList" styleclass="ACop_LBL_accTransLeftBold"    >
				<mba:message key="CCTransDet.TransactionListLbl"/>
				</Label>				
			</Panel>
	
			
		</Panel>
		
		<Table id="miniStatementTable" styleclass="AcopminiStmt_TBL_Main"  >
			
		 	<tHeader id="AcOpdet_Theader" styleclass="AcopminiStmt_TBL_tHeader" headerheight="48"  >
		 	
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLblFirst" >
					<mba:message key="CCTransDet.DateLbl"/>
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1" >
					<mba:message key="CCTransDet.DescriptionLbl"/>					
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1" >
					<mba:message key="CCTransDet.CrDrLbl"/>
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1" >
					<mba:message key="CCTransDet.AmountLbl"/>
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1" >
					
				</Label>
				
			</tHeader>
 
         <mba:set var="noOfrecs" value="${cfn:length(ValueObject6)}"></mba:set>
			<mba:forEach items="${ValueObject6}" var="ccTxnDetails" varStatus="loop">
			<tRow  id="AcOpdet_TRow" styleclass="AcopminiStmt_TBL_tRow1" rowheight="48" onclick="AndroidTab_CreditCardStatementDetails&amp;SELECT_ID=<mba:out value="${loop.index}"/>&amp;noOfrecs=${noOfrecs} ">
				
				<Label id="HeaderLabel112"  styleclass="AcopminiStmt_LBL_TableLbl" >
					<mba:out value="${ccTxnDetails.txnDate}"/>
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_TableLbl" >
					<mba:out value="${ccTxnDetails.txnRemarks}"/>
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_TableLbl" >
					<mba:out value="${ccTxnDetails.txnTypeDesc}"/>
				</Label>

				<mba:choose>
				<mba:when test="${ccTxnDetails.txnType eq '04'}">
					<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_TableLblGreen" >
						<mba:out value="${ccTxnDetails.originalAmt}"/>
					</Label>
				</mba:when>
				
				<mba:otherwise>
					<Label id="Label_amount" styleclass="AcopminiStmt_LBL_TableLblRed">
						<mba:out value="${ccTxnDetails.originalAmt}"/>
					</Label>
				</mba:otherwise>
				</mba:choose>

				<Image id="successimage" imagesrc="arrow.png" umeenabled="false" styleclass="TransfersSuccess_Image" />
			</tRow>
			</mba:forEach>
			

		</Table>
		
		<Panel id="PNL_Buttons" width="100%" height="48dp" margintop="24dp" >
		
			<Button id="AcOptxnHistDet_BTN_GetStatus" name="AcOptxnHistDet_BTN_GetStatus" type="button" value="Login" bgimagesrc="secondary_action_grey.png"
					anchor="AndroidTab_CreditCardDetails&amp;CREDIT_ACCOUNT=<mba:out value="${position.index}"/>"  styleclass="AcopTrans_BTN_OKMiddle">
					<mba:message key="CCTransDet.Button.Ok"/>
			</Button>
		
		</Panel>
		
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>
</Panel>
	
	
</Viewcontainer>
