<%@ include file="AB_IncludeImports.jsp" %>
<Viewcontainer id="AB_AirtimeCash2MobVoucherTopUp_Cnfm" supportedorientation="all" stylesheet="AB_android_tablet_styles"  bgimagesrc="background_db.png">

	<mba:set var="title"><fmt:message key="HomePage.Airtime.Top.Up"/></mba:set>
    <jsp:include page="AB_Header.jsp" >
    	<jsp:param name="title" value="${title}"/>
	</jsp:include> 
		
	<Panel id="CTMVoucherCnfmPanel1"  styleclass="PanelStyle_cashtovoucher" sepspacing="0" >
		<Label id="CTMVoucherCnfmLabel1" sepspacing="0" styleclass="HeaderLabel">
			<fmt:message key="Airtime.Cash2MobVoucher"/>
		</Label>
 
		<Panel id="CTMVoucherCnfmPanel2" sepspacing="0" styleclass="TransactionPanelStyle123">
			
			<Panel id="CTMVoucherCnfmPanel3" styleclass="TransactionPanelStyle_Airtime12">
				<Image left="5%" top="3%" id="Headerimage1" imagesrc="step3_2.png" umeenabled="false"/>
			</Panel>
	        
	        <%@ include file="AB_Error.jsp" %>
	        
	        <Panel halign="center" id="CTMVoucherCnfmPanel4" layout="vertical" top="25%" sepspacing="0" styleclass="form_details_Vou">
	        
				<Panel height="8%" layout="horizontal" sepspacing="10"  width="100%">
					<Label id="CTMVoucherCnfmLabel2" styleclass="Label_Components">
						<fmt:message key="Airtime.MNO"/>
                	</Label>
               		<Label id="CTMVoucherCnfmLabel3" styleclass="Label_Components" left="55%">
						<mbaParams:value key="MNO"/>
                	</Label>
				</Panel>
			
				<Panel height="8%" layout="horizontal" sepspacing="10">
					<Label id="CTMVoucherCnfmLabel4" styleclass="Label_Components">
						<fmt:message key="Airtime.MobileNo"/>
                	</Label>
               		<Label id="ATMVoucherCnfmLabel7" styleclass="Label_Components_one">
				    	<mba:out value="${COUNTRY_CODE}"/>
			    	</Label>
                	<Label id="ATMVoucherCnfmLabel11" styleclass="Label_Components_Two">
						<mbaParams:value key="BeneficiaryMobileNo"/>
                	</Label> 
				</Panel>
			
				<Panel height="8%" layout="horizontal" sepspacing="10" width="100%">
		        	<Label id="CTMVoucherCnfmLabel6" styleclass="Label_Components">
				    	<fmt:message key="Airtime.AirtimeValue"/>
			    	</Label>
			    	
			    	<Label id="SFTTransactionLabel5" styleclass="Label_Components_one">
				    	<mba:out value="${sessionScope.loginVO.currencyCode}"/>
			    	</Label>
			    	
			     	<Label id="CTMVoucherCnfmLabel7" styleclass="Label_Components_Two">
						<mbaParams:value key="Amount"/>
                	</Label>
				</Panel>
			</Panel>
				
			<Panel halign="center" sepspacing="10" top="50%" height="25%" left="20%" layout="Horizontal">
				<%@ include file="AB_DeliveryMechanism.jsp"%>
			</Panel>
            
            <Panel layout="horizontal" id="CTMVoucherCnfmPanel5" left="30%" top="85%" sepspacing="12">
           		<Button value="Back" id="BackButton" styleclass="Button_All" type="submit">
                	<fmt:message key="Button.Back"/>
                </Button>
                <Button value="Continue" id="ContinueButton" styleclass="Button_All" type="submit">
                    <fmt:message key="Button.Continue"/>
                </Button>
                <Button value="Cancel" id="CancelButton" styleclass="Button_Cancel" type="submit">
                    <fmt:message key="Button.Cancel"/>
                </Button>         
            </Panel>
		</Panel>
	</Panel>
	<mbaParams:mbparam/>
	<mbaParams:sessionKey/>	
</Viewcontainer>
