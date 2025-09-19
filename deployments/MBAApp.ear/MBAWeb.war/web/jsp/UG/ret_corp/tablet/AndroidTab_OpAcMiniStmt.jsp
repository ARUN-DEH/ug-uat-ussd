<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_OpAcMiniStmt" layout="vertical" bgimagesrc="fb_login_bg.png" sepspacing="0" pagetype="update">
	
	
	
	<!-- Right Bottom -->
	
	<Panel id="AcOpdet_PNL_Workflow" styleclass="AcOpMini_PNLsty_Workflow" layout="vertical" sepspacing="0" vscrollable="true" >
		
		<Panel id="AcOpdet_PNL_Help" styleclass="HelpImg_PNL_generic" >
			
			<mba:Help/>
		</Panel>
		
		<Panel id="AcOpdet_PNL_AMOUNT_Main" styleclass="AcOpMinistmy_PNL_textGen"  layout="horizontal" sepspacing="0">
		
			<Panel id="AcOpdet_PNL_AMOUNT" styleclass="AcOpMinistmy_PNL_textGenLeft" layout="horizontal">			
				
				<Label id="AcOpdet_LBL_AMT" styleclass="ACop_LBL_accTransLeftBold">
					<mba:message key="OpAcMiniStmt.AvlBalLbl"/>
				</Label>
				<Label id="AcOpdet_LBL_AMOUNT" styleclass="ACop_LBL_accTransNormal"  ><mba:out value="${AMOUNT}"/></Label>
			
			</Panel>
			
			<Panel id="AcOpdet_PNL_ACCOUNT_TYPE" styleclass="AcOpMinistmy_PNL_textGenRight"  layout="horizontal"  >
				<Label id="AcOpdet_LBL_ACC_TYPE" styleclass="ACop_LBL_accTransLeftBold">
					<mba:message key="OpAcMiniStmt.AccTypeLbl"/>
				</Label>
				<Label id="AcOpdet_LBL_ACCOUNT_TYPE" styleclass="ACop_LBL_accTransNormal"  ><mba:out value="${ACCOUNT_TYPE}"/></Label>	
			</Panel>
					
			
		</Panel>
		
		<Table id="miniStatementTable" styleclass="AcopminiStmt_TBL_MainChq"  >

		 	<tHeader styleclass="AcopminiStmt_TBL_tHeader">
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLblFirst1" >
					<mba:message key="OpAcMiniStmt.DateLbl"/>
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1" >
					<mba:message key="OpAcMiniStmt.DescriptionLbl"/>
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1" >
					<mba:message key="OpAcMiniStmt.CrDrLbl"/>
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1" >
					<mba:message key="OpAcMiniStmt.AmountLbl"/>(<mba:out name="CRN_CODE" object="cache"/>)
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_tHeaderLbl1" >
					
				</Label>
			</tHeader>
 

			<mba:set var="noOfrecs" value="${cfn:length(ValueObject1)}"></mba:set>
			<mba:forEach items="${MINI_STMT_DETAIL}" var="miniStatement" varStatus="loop">
			
			<tRow  styleclass="AcopminiStmt_TBL_tRow1" rowheight="48dp" valign="middle" onclick="AndroidTab_OperStatementDetails&amp;SELECT_ID=<mba:out value="${loop.index}"/>&amp;noOfrecs=${noOfrecs} ">
				
				<Label id="HeaderLabel112"  styleclass="AcopminiStmt_LBL_TableLblChq"  >
					<mba:out value="${miniStatement.transactionDate}"/>
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_TableLbl" >
					<mba:out value="${miniStatement.transactionRemarks}"/>
				</Label>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_TableLbl" >
					<mba:out value="${miniStatement.amountType}"/>
				</Label>
								
				<mba:choose>

				<mba:when test="${miniStatement.amountType eq 'CR'}">
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_TableLblGreen" >
					<mba:out value="${miniStatement.amount}"/>
				</Label>
				</mba:when>

				<mba:otherwise>
				<Label id="HeaderLabel112" styleclass="AcopminiStmt_LBL_TableLblRed" >
					<mba:out value="${miniStatement.amount}"/>
				</Label>
				</mba:otherwise>

				</mba:choose>
				
				<Image id="successimage" imagesrc="arrow.png" umeenabled="false" styleclass="TransfersSuccess_Image" />
			</tRow>
			
			</mba:forEach>
			

		</Table>
		
		<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
		<mba:mbparam/>
		
	</Panel>
		
	
</Viewcontainer>
