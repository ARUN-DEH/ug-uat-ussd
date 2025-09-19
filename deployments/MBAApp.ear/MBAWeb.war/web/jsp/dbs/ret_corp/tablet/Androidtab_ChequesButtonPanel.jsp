<Panel id="AcTransfer_PNL_btnPanel" styleclass="ButtonPaneL_Style"  >					
	
	<mba:choose>
		<mba:when test="${CLICKED eq 'CHQENQ'}">		
			<Button id="TransferAc_BTN_accEnq" name="TransferAc_BTN_accEnq" anchor="AndroidTab_ChequesEnqURLRq&amp;TYPE=OPR&amp;menuId=CHQINQ&amp;CLICKED=CHQENQ" styleclass="ButtonPaneLBTN_Style11" type="button">
				<mba:message key="Cheques.ChqBkReq.BtnChqEnq"/>
			</Button>        
		</mba:when>               
        <mba:otherwise>
			<Button id="TransferAc_BTN_accEnq" name="TransferAc_BTN_accEnq" anchor="AndroidTab_ChequesEnqURLRq&amp;TYPE=OPR&amp;menuId=CHQINQ&amp;CLICKED=CHQENQ" styleclass="ButtonPaneLBTN_Style1" type="button">
				<mba:message key="Cheques.ChqBkReq.BtnChqEnq"/>
			</Button>        
		</mba:otherwise>
   	</mba:choose>
	
	<mba:choose>
		<mba:when test="${CLICKED eq 'STOPCHQ'}">		
			<Button id="TransferAc_BTN_minStmt" name="TransferAc_BTN_minStmt" styleclass="ButtonPaneLBTN_Style21" type="button" anchor="AndroidTab_ChequesStopChq&amp;RequestId=SCR&amp;menuId=CHQINQ&amp;CLICKED=STOPCHQ&amp;ACCOUNT_TYPE=OPR" >
				<mba:message key="Cheques.ChqBkReq.BtnStpChq"/>
			</Button>
		</mba:when>               
        <mba:otherwise>
		<Button id="TransferAc_BTN_minStmt" name="TransferAc_BTN_minStmt" styleclass="ButtonPaneLBTN_Style2" type="button" anchor="AndroidTab_ChequesStopChq&amp;RequestId=SCR&amp;menuId=CHQINQ&amp;CLICKED=STOPCHQ&amp;ACCOUNT_TYPE=OPR">
			<mba:message key="Cheques.ChqBkReq.BtnStpChq"/>
		</Button>		
	</mba:otherwise>
   	</mba:choose>
   	
	<mba:choose>
		<mba:when test="${CLICKED eq 'CHQBKREQ'}">		
			<Button id="TransferAc_BTN_tranHist" name="TransferAc_BTN_tranHist" styleclass="ButtonPaneLBTN_Style31" type="button" anchor="AndroidTab_ChequesChqBkReqURLRq&amp;TYPE=OPR&amp;menuId=CHQINQ&amp;CLICKED=CHQBKREQ">
				<mba:message key="Cheques.ChqBkReq.BtnChqBkReq"/>
			</Button>
		</mba:when>               
        <mba:otherwise>
			<Button id="TransferAc_BTN_tranHist" name="TransferAc_BTN_tranHist" styleclass="ButtonPaneLBTN_Style3" type="button" anchor="AndroidTab_ChequesChqBkReqURLRq&amp;TYPE=OPR&amp;menuId=CHQINQ&amp;CLICKED=CHQBKREQ">
				<mba:message key="Cheques.ChqBkReq.BtnChqBkReq"/>
			</Button>
		</mba:otherwise>
   	</mba:choose>
	
	<mba:choose>
		<mba:when test="${CLICKED eq 'CHQVIEW'}">		
			<Button id="TransferAc_BTN_tranHist" name="TransferAc_BTN_tranHist" styleclass="ButtonPaneLBTN_Style41" type="button" anchor="AndroidTab_ChequeImageInquiry&amp;TYPE=OPR&amp;menuId=CHQINQ&amp;CLICKED=CHQVIEW">
				<mba:message key="View.CheckImage1"/>
			</Button>
		</mba:when>               
        <mba:otherwise>
			<Button id="TransferAc_BTN_tranHist" name="TransferAc_BTN_tranHist" styleclass="ButtonPaneLBTN_Style4" type="button" anchor="AndroidTab_ChequeImageInquiry&amp;TYPE=OPR&amp;menuId=CHQINQ&amp;CLICKED=CHQVIEW">
		<mba:message key="View.CheckImage1"/>
			</Button>
		</mba:otherwise>
   	</mba:choose>
   	
   	<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSep_Style"/>				
</Panel>	
