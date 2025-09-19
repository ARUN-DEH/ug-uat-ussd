<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_LoanAcTransHist" layout="vertical" bgimagesrc="fb_login_bg.png" sepspacing="0" pagetype="update">
				 <!-- Right Panel bottom -->				
	
	 <Panel id="AcOpdet_PNL_Workflow" styleclass="AcOpMini_PNLsty_Workflow" layout="vertical" sepspacing="0" vscrollable="true" >
	 	 	
		
		<Panel id="AcOpdet_PNL_HELP" styleclass="HelpImg_PNL_generic" >
		
			<mba:Help/>
					
		</Panel>
		<Panel id="AcOpdet_PNL_TransType" styleclass="Acdem_PNL_DeamtTxn" layout="horizontal" sepspacing="0">
			
			<Label id="AcOpdet_LBL_TransType" styleclass="AcDem_LBL_HoldISINleft" >
				<mba:message key="TransactionHistory.ApplyFilter"/>
			</Label>

									 

  											<Input type="radio" id="ApplyFilter" name="ApplyFilter" value="lastntxn" checked="1" styleclass="Chkbox_IMG" /> 

  											<Label styleclass="ACdep_LBL_checkboxleft"><mba:message key="TransactionHistory.LastNtxns"/></Label> 

  									 

  											<Input type="radio" id="ApplyFilter" name="ApplyFilter" value="daterange" styleclass="Chkbox_IMG_transaction" /> 

  											<Label styleclass="ACdep_LBL_checkboxleft"><mba:message key="AcTransHist.DateRangeLbl"/></Label> 

  									 

  				</Panel>
		
		
		<Panel id="LastNtxn" styleclass="Transfers_Panel_Components">
								<Label id="Payment_LBL_Remarks" styleclass="AcDem_LBL_HoldISINleft">
									<mba:message key="TransactionHistory.LastNtxns"/>
								</Label>
								
								<Input id="txnSrcLatestNoOfTxns" name="txnSrcLatestNoOfTxns" type="number" maxlength="2"  styleclass="txnHist_right_txtboxnew" size="20" />
					</Panel>
					
				
		
		<Panel id="AcOpdet_PNL_Date" styleclass="TwoColumn_LBL_generic" layout="horizontal" sepspacing="0" >
			<Label id="AcOpdet_LBL_DateRange" styleclass="AcDem_LBL_HoldISINleft"  >
				<mba:message key="AcTransHist.DateRangeLbl"/>
			</Label>
										
			<Date id="txnSrcFromDate" name="txnSrcFromDate" format="<mba:message key="MBTab_DateFormat"/>"  styleclass="AcDem_DATE_DematTxn" >
			${fn:parseCurrentDateWithFormat(cm, MBTAB_DATE_FORMAT) }
			</Date>
						 
			<Label id="AcOpdet_LBL_DateRangeTo" styleclass="AcDem_LBL_HoldISINTO">
				<mba:message key="AcTransHist.DateRangeToLbl"/>
			</Label>
			<Date id="txnSrcToDate" name="txnSrcToDate" format="<mba:message key="MBTab_DateFormat"/>" styleclass="AcDem_DATE_DematTxnright">
			${fn:parseCurrentDateWithFormat(cm, MBTAB_DATE_FORMAT) }
			</Date>
		</Panel>
		
	    	<Panel id="AcOpdet_PNL_Amount" styleclass="Acdem_PNL_DeamtTxn"  layout="horizontal" sepspacing="0" >
		    <Label id="AcOpdet_LBL_Amount" styleclass="AcDem_LBL_HoldISINleft" >
		    	<mba:message key="AcTransHist.AmountLbl"/>
		    </Label>
		
		    <Input id="txnSrcMinAmt" name="txnSrcMinAmt" type="number" styleclass="AC_INP_inputLeft" />
		    <Input id="txnSrcMaxAmt" name="txnSrcMaxAmt" type="number" styleclass="AC_INP_inputRight" />
	    	</Panel>
		
		<Panel id="AcOpdet_PNL_CheqNbr" styleclass="Acdem_PNL_DeamtTxn" layout="horizontal" sepspacing="0">
		    <Label id="AcOpdet_LBL_CheqNbr" styleclass="AcDem_LBL_HoldISINleft" >
		    	<mba:message key="AcTransHist.CheqNbrLbl"/>	
		    </Label>
		    
		    <Input id="txnSrchBeginChkNo" name="txnSrchBeginChkNo" type="number" placeholder="From"  styleclass="AC_INP_inputLeft" />
		    <Input id="txnSrchEndChkNo" name="txnSrchEndChkNo" type="number" placeholder="To"  styleclass="AC_INP_inputRight" />
		</Panel>
		
		
		<Panel id="AcOpdet_PNL_TransType" styleclass="Acdem_PNL_DeamtTxn" layout="horizontal" sepspacing="0">
			
			<Label id="AcOpdet_LBL_TransType" styleclass="AcDem_LBL_HoldISINleft" >
				<mba:message key="AcTransHist.TransTypeLbl"/>
			</Label>
			
			<Input id="TxnType" name="TxnType" type="checkbox" styleclass="Chkbox_IMG" value="05" />
			<Label id="AcOpdet_LBL_Debit" styleclass="ACdep_LBL_checkboxleft"  >
				<mba:message key="AcTransHist.DebitLbl"/>
			</Label>
			
			<Input id="TxnType" name="TxnType" type="checkbox" styleclass="Chkbox_IMG_transaction"  value="04" />
			<Label id="AcOpdet_LBL_Credit" styleclass="ACdep_LBL_checkboxleft"  >
				<mba:message key="AcTransHist.CreditLbl"/>
			</Label>
		</Panel>
		
		<Panel id="AcOpdet_PNL_Components" name="line" styleclass="Transfers_Panel_Components">
             		<Image id="AcOpdet_IMG_Page_Seperator" imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" /> 
       	 	</Panel> 
        
        		
		
        
		
		<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0" layout="horizontal" >

			<Button id="Reset" name="Reset" type="button" bgimagesrc="secondary_action_grey.png" value="CancelRq" anchor="AndroidTab_LoanAccountTransactionHistoryCriteriaRq" styleclass="Button_rightGrey_TransferMain">
				<mba:message key="AcTransHist.Button.Reset"/>
			</Button>
			
			<Button id="FullStmtInqRq" name="FullStmtInqRq" type="submit" value="FullStmtInqRq" bgimagesrc="primary_action_blue.png" styleclass="Button_rightGrey_TransferMainRight">
				<mba:message key="AcTransHist.Button.Submit"/>
			</Button>
		
		</Panel>
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>
	</Panel>
	
</Viewcontainer>