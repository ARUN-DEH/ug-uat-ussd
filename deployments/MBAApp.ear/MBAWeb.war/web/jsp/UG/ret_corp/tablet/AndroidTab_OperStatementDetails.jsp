<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_OperStatementDetails" layout="vertical" bgimagesrc="fb_login_bg.png" sepspacing="0" pagetype="update">
	
	
	
	<!-- Right Bottom -->
	<Panel id="AcOpdet_PNL_Workflow" styleclass="AcOpMini_PNLsty_Workflow" layout="vertical" sepspacing="0" vscrollable="true" >
		
		<Panel id="AcOpdet_PNL_AMOUNT_Main" styleclass="AcOpMinistmy_PNL_textGen"  layout="horizontal" sepspacing="0">
		
			<Panel id="AcOpdet_PNL_AMOUNT" styleclass="MiniPanel_left" layout="horizontal">			
				
				<Label id="AcOpdet_LBL_AMT" styleclass="ACop_LBL_accTransLeftBold">
					<mba:message key="OpAcMiniStmt.AvlBalLbl"/>
				</Label>
				<Label id="AcOpdet_LBL_AMOUNT" styleclass="minilabel_right"><mba:out value="${AMOUNT}"/></Label>
			
			</Panel>
			
			<Panel id="AcOpdet_PNL_ACCOUNT_TYPE" styleclass="MiniPanel_right"  layout="horizontal"  >
				<Label id="AcOpdet_LBL_ACC_TYPE" styleclass="ACop_LBL_accTransLeftBold">
					<mba:message key="OpAcMiniStmt.AccTypeLbl"/>
				</Label>
				<Label id="AcOpdet_LBL_ACCOUNT_TYPE" styleclass="minilabel_right"><mba:out value="${ACCOUNT_TYPE}"/></Label>	
			</Panel>
			<mba:Help/>		
			
		</Panel>
		
		<mba:set var="miniStatement" value="${ValueObject1}"></mba:set>
         <mba:set var="i" value="${SELECT_ID}"></mba:set>
         <mba:set var="noOfrecs" value="${noOfrecs}"></mba:set>
		  <Panel styleclass="VAS_PNL_bgclor" layout="horizontal" >
			  <Label id="title" name="title" styleclass="ACop_LBL_VasTitle"  ><mba:message key="MINISTATEMENT.transactionid"/><mba:out value="${miniStatement[i].lastTxnId}"/></Label>
			  
			</Panel>
		
		
      
            
            
   <mba:choose>
   <mba:when test="${noOfrecs eq 1}">
   
   
	</mba:when>
	
	<mba:when test="${SELECT_ID eq 0}">
	<Panel id="AcOpdet_PNL_ACCOUNT_TYPE" styleclass="Transfers_Panel_Components" >
	    <Button id="Next_Button" name="Next_Button" type="button"  styleclass="NextButton_Right" bgimagesrc="rightarrow.png" anchor="AndroidTab_OperStatementDetails&amp;noOfrecs=<mba:out value="${noOfrecs}"/>&amp;SELECT_ID=<mba:out value="${SELECT_ID+1}"/>"></Button>
            
            </Panel>
	</mba:when>
	
	
	<mba:when test="${SELECT_ID eq noOfrecs-1}">
	<Panel id="AcOpdet_PNL_ACCOUNT_TYPE" styleclass="Transfers_Panel_Components"   >
    <Button id="Previous_Button" name="Previous_Button" type="button"  styleclass="PrevButton_Left" bgimagesrc="leftarrow.png" anchor="AndroidTab_OperStatementDetails&amp;noOfrecs=<mba:out value="${noOfrecs}"/>&amp;SELECT_ID=<mba:out value="${SELECT_ID-1}"/>"></Button>
           
    </Panel>        
	</mba:when>
	<mba:otherwise>
   
	<Panel id="AcOpdet_PNL_ACCOUNT_TYPE" styleclass="Transfers_Panel_Components"   >
  
            
      <Button id="Previous_Button" name="Previous_Button" type="button"  styleclass="PrevButton_Left" bgimagesrc="leftarrow.png" anchor="AndroidTab_OperStatementDetails&amp;noOfrecs=<mba:out value="${noOfrecs}"/>&amp;SELECT_ID=<mba:out value="${SELECT_ID-1}"/>"></Button>
            
            
       <Button id="Next_Button" name="Next_Button" type="button"  styleclass="NextButton_Right" bgimagesrc="rightarrow.png" anchor="AndroidTab_OperStatementDetails&amp;noOfrecs=<mba:out value="${noOfrecs}"/>&amp;SELECT_ID=<mba:out value="${SELECT_ID+1}"/>"></Button>
            
    </Panel> 
	</mba:otherwise>
	</mba:choose>
	
		<Panel id="MobileNum" styleclass="Transfers_Panel_Components">
			<Label id="Label_mobNum" styleclass="minidet_left"><mba:message key="MINISTATEMENT.date"/></Label>

			<Label id="Label_mobNumVal" styleclass="minidet_right">
				<mba:out value="${miniStatement[i].transactionDate}"/>
			</Label>
		</Panel>
		
		
		
		<Panel id="MobileNum" styleclass="Transfers_Panel_Components">
			<Label id="Label_mobNum" styleclass="minidet_left"><mba:message key="MINISTATEMENT.descritpion"/></Label>

			<Label id="Label_mobNumVal" styleclass="minidet_right">
				<mba:out value="${miniStatement[i].transactionRemarks}"/>
			</Label>
		</Panel>
		
		
		<Panel id="MobileNum" styleclass="Transfers_Panel_Components">
			<Label id="Label_mobNum" styleclass="minidet_left"><mba:message key="MINISTATEMENT.type"/></Label>

			<Label id="Label_mobNumVal" styleclass="minidet_right">
				<mba:out value="${miniStatement[i].amountType}"/>
			</Label>
		</Panel>
		
		
		
		<Panel id="amount" styleclass="Transfers_Panel_Components">
			<Label id="Label_mobNum" styleclass="minidet_left"><mba:message key="MINISTATEMENT.amount"/></Label>

			<mba:choose>

				<mba:when test="${miniStatement[i].amountType eq 'CR'}">
					<Label id="Label_amount" styleclass="minidet_rightGreen">
					<mba:out value="${miniStatement[i].amount}"/>
					</Label>
					</mba:when>

				<mba:otherwise>
					<Label id="Label_amount" styleclass="minidet_rightRed">
					<mba:out value="${miniStatement[i].amount}"/>
					</Label>
				</mba:otherwise>

				</mba:choose>
		</Panel>
		
		
		
		<Panel id="valuedate" styleclass="Transfers_Panel_Components">
			<Label id="Label_mobNum" styleclass="minidet_left"><mba:message key="MINISTATEMENT.valuedate"/></Label>

			<Label id="label_valuedate" styleclass="minidet_right">
				 <mba:out value="${miniStatement[i].valueDate}"/>
			</Label>
		</Panel>
		
		<Panel id="natureoftrans" styleclass="Transfers_Panel_Components">
			<Label id="Label_mobNum" styleclass="minidet_left"><mba:message key="MINISTATEMENT.natureoftxn"/></Label>

			<Label id="label_natureoftransaction" styleclass="minidet_right">
				 <mba:out value="${miniStatement[i].natureTransaction}"/>
			</Label>
		</Panel>
		
	<mba:choose>
		<mba:when test="${not empty(miniStatement[i].instrumentId)}">
		<Panel id="natureoftrans" styleclass="Transfers_Panel_Components">
			<Label id="Label_mobNum" styleclass="minidet_left"><mba:message key="MINISTATEMENT.instrid"/></Label>

			<Label id="label_natureoftransaction" styleclass="minidet_right">
				 <mba:out value="${miniStatement[i].instrumentId}"/>
			</Label>
		</Panel>
		
		
		<Panel id="line" styleclass="Transfers_Panel_Components">
			<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style"/>
		</Panel>

		<Panel id="ButtonPanel"  styleclass="TransfersButton_Panel" sepspacing="0" >
			<Button id="BackTo" name="BackTo" type="button"  anchor="AndroidTab_Account_ChequeImage&amp;CHEQUE_NUMBER=${miniStatement[i].instrumentId}&amp;CHQ=NA" styleclass="Transfer_BlueButton_Ok" bgimagesrc="primary_action_blue.png">
			<mba:message key="View.CheckImage1"/>	
				
			</Button>
		</Panel>
		
		</mba:when>
	</mba:choose>
		
		<Input type="text" id="FMB_PAGE" name="FMB_PAGE"  value="AndroidTab_OperStatementDetails" hidden="1" />
		<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
		<mba:mbparam/>
		
	</Panel>
		
	
</Viewcontainer>
