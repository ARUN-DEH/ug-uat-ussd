<Panel id="AcTransfer_PNL_btnPanel" styleclass="ButtonPaneL_Style"  >					
	
	
		<mba:choose>
		<mba:when test="${CLICKED eq 'REGMMID'}">		
			<Button id="TransferAc_BTN_tranHist" name="TransferAc_BTN_tranHist" styleclass="ImpsButtonPaneLBTN_Style11" type="button" anchor="AndroidTab_PaymentRegMMID&amp;menuId=RGMMID&amp;TabValue=REGMMID&amp;CLICKED=REGMMID&amp;Index=0">
				<mba:message key="IMPSTransfer.Register_MMID"/>
			</Button>
		</mba:when>               
        <mba:otherwise>
			<Button id="TransferAc_BTN_tranHist" name="TransferAc_BTN_tranHist" styleclass="ImpsButtonPaneLBTN_Style1" type="button" anchor="AndroidTab_PaymentRegMMID&amp;menuId=RGMMID&amp;TabValue=REGMMID&amp;CLICKED=REGMMID&amp;Index=0">
				<mba:message key="IMPSTransfer.Register_MMID"/>
			</Button>
		</mba:otherwise>
   	</mba:choose>
   	
   	
   		<mba:choose>
		<mba:when test="${CLICKED eq 'VIEWMMID'}">		
			<Button id="TransferAc_BTN_tranHist" name="TransferAc_BTN_tranHist" styleclass="ImpsButtonPaneLBTN_Style21" type="button" anchor="AndroidTab_PaymentViewMMID&amp;menuId=VIEWMMID&amp;TabValue=VIEWMMID&amp;CLICKED=VIEWMMID&amp;Index=0">
				<mba:message key="IMPSTransfer.View_MMID"/>
			</Button>
		</mba:when>               
        <mba:otherwise>
			<Button id="TransferAc_BTN_tranHist" name="TransferAc_BTN_tranHist" styleclass="ImpsButtonPaneLBTN_Style2" type="button" anchor="AndroidTab_PaymentViewMMID&amp;menuId=VIEWMMID&amp;TabValue=VIEWMMID&amp;CLICKED=VIEWMMID&amp;Index=0">
				<mba:message key="IMPSTransfer.View_MMID"/>
			</Button>
		</mba:otherwise>
   	</mba:choose>
	
	
	
	<mba:choose>
		<mba:when test="${CLICKED eq 'IFSC'}">		
			<Button id="TransferAc_BTN_accEnq" name="TransferAc_BTN_accEnq" anchor="AndroidTab_IMPSPayment&amp;TabValue=IFSC&amp;CLICKED=IFSC&amp;Index=0" styleclass="ImpsButtonPaneLBTN_Style31" type="button">
				<mba:message key="IMPSTransfer.IFSC_and_Account"/>
			</Button>        
		</mba:when>               
        <mba:otherwise>
			<Button id="TransferAc_BTN_accEnq" name="TransferAc_BTN_accEnq" anchor="AndroidTab_IMPSPayment&amp;TabValue=IFSC&amp;CLICKED=IFSC&amp;Index=0" styleclass="ImpsButtonPaneLBTN_Style3" type="button">
				<mba:message key="IMPSTransfer.IFSC_and_Account"/>
			</Button>        
		</mba:otherwise>
   	</mba:choose>
	
	<mba:choose>
		<mba:when test="${CLICKED eq 'MMID'}">		
			<Button id="TransferAc_BTN_minStmt" name="TransferAc_BTN_minStmt" styleclass="ImpsButtonPaneLBTN_Style41" type="button" anchor="AndroidTab_PaymentMMID&amp;menuId=IMPSFT&amp;TabValue=MMID&amp;CLICKED=MMID&amp;Index=0" >
				<mba:message key="IMPSTransfer.MMID_and_Mobile"/>
			</Button>
		</mba:when>               
        <mba:otherwise>
		<Button id="TransferAc_BTN_minStmt" name="TransferAc_BTN_minStmt" styleclass="ImpsButtonPaneLBTN_Style4" type="button" anchor="AndroidTab_PaymentMMID&amp;menuId=IMPSFT&amp;TabValue=MMID&amp;CLICKED=MMID&amp;Index=0">
			<mba:message key="IMPSTransfer.MMID_and_Mobile"/>
		</Button>		
	</mba:otherwise>
   	</mba:choose>
   	
	<mba:choose>
		<mba:when test="${CLICKED eq 'MERCHANT'}">		
			<Button id="TransferAc_BTN_tranHist" name="TransferAc_BTN_tranHist" styleclass="ImpsButtonPaneLBTN_Style51" type="button" anchor="AndroidTab_PaymentMerchant&amp;menuId=IMPSPM&amp;TabValue=MERCHANT&amp;CLICKED=MERCHANT&amp;Index=0">
				<mba:message key="IMPSTransfer.Merchant"/>
			</Button>
		</mba:when>               
        <mba:otherwise>
			<Button id="TransferAc_BTN_tranHist" name="TransferAc_BTN_tranHist" styleclass="ImpsButtonPaneLBTN_Style5" type="button" anchor="AndroidTab_PaymentMerchant&amp;menuId=IMPSPM&amp;TabValue=MERCHANT&amp;CLICKED=MERCHANT&amp;Index=0">
				<mba:message key="IMPSTransfer.Merchant"/>
			</Button>
		</mba:otherwise>
   	</mba:choose>
   	
   	
   	
   	<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSep_Style"/>				
</Panel>	
