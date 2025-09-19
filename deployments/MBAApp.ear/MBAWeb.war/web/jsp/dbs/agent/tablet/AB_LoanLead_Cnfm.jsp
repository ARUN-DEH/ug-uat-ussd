<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_LoanLead_Cnfm" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png"  >
	
	<mba:set var="title"><fmt:message key="HomePage.Initiate.Loan.Lead"/></mba:set>
    <jsp:include page="AB_Header.jsp" >
    	<jsp:param name="title" value="${title}"/>
	</jsp:include>
	
	<Panel id="LOCnfmPanel1" styleclass="PanelStyle_cashtovoucher" sepspacing="0">
	    
	    <Label styleclass="HeaderLabel" id="LOLabel1" sepspacing="0">
	        <fmt:message key="HomePage.Initiate.Loan.Lead"/>
	    </Label>
		
		<Panel id="LOCnfmPanel2" sepspacing="0" styleclass="TransactionPanelStyle123">
		
			<Panel id="LOCnfmPanel3" styleclass="TransactionPanelStyle_IL">
				<Image left="5%" top="3%" id="Headerimage1" imagesrc="step3_2.png" umeenabled="false"/>
        	</Panel>
        	       
        	<%@ include file="AB_Error.jsp"%>  	
        	        	
        	<Panel halign="center" id="LOCnfmPanel4" layout="vertical" top="100"   sepspacing="0" styleclass="form_details"  >
        	        	
				<Panel  height="35" top="0" layout="horizontal"  sepspacing="10"   >
					<Label  id="LOLabel2" styleclass="Label_Components" >
						<fmt:message key="Loan.Lead.First.Name"/>
                	</Label>
               		<Label  id="LOLabel3" styleclass="Label_Components" >
						<mbaParams:value key="FirstName"/>
                	</Label>
				</Panel>			
			
				<Panel  height="35" layout="horizontal"      sepspacing="10">
					<Label  id="LOLabel4" styleclass="Label_Components" >
						<fmt:message key="Loan.Lead.Last.Name"/>
                	</Label>
               		<Label  id="LOLabel5"  styleclass="Label_Components" >
					 	<mbaParams:value key="LastName"/>
                	</Label>
				</Panel>
			
				<Panel height="35" layout="horizontal"     sepspacing="10">
					<Label  id="LOLabel6"  styleclass="Label_Components" >
						<fmt:message key="Loan.Lead.Mobile.Number"/>
                	</Label>
                	<Label  id="CDTransactionLabel7" styleclass="Label_Components_one"   >
				        <mba:out value="${COUNTRY_CODE}"/>
			        </Label>
                	<Label  id="LOLabel7"  styleclass="Label_Components" >
					 	<mbaParams:value key="CUST_MSISDN"/>
                	</Label>
				</Panel>
						
				<Panel  height="35" layout="horizontal"   sepspacing="10">
					<Label   id="LOLabel8"   styleclass="Label_Components" >
						<fmt:message key="LoanLead.IdentificationType"/>
                	</Label>
             		<Label   id="LOLabel9"   styleclass="Label_Components" >
					 	<mbaParams:value key="IdentificationType"/>
                	</Label>
				</Panel>
			
			
				<Panel height="35" layout="horizontal"   sepspacing="10">
					<Label  id="LOLabel10"  styleclass="Label_Components">
						<fmt:message key="LoanLead.IdentificationNumber"/>
                	</Label>
                	<Label  id="LOLabel11"  styleclass="Label_Components" >
						 <mbaParams:value key="IdentificationNo"/>
               	 	</Label>
				</Panel>
			
			
				<Panel height="35" layout="horizontal"   sepspacing="10">
                	<Label id="LOLabel12"  styleclass="Label_Components" >
					 	<fmt:message key="Lead.Origination.For"/>
                	</Label>
			
                	<Label id="LOLabel13"  styleclass="Label_Components" >
					 	<mbaParams:value key="AccountType"/>
                	</Label>
				</Panel>
			</Panel>
			<Panel halign="center" sepspacing="15" top="59%" height="25%" left="20%" layout="Horizontal" valign="middle" >
				 <%@ include file="AB_DeliveryMechanism.jsp"%>
			</Panel>
					
            <Panel layout="horizontal" id="Button_Panel" sepspacing="15" left="30%" top="85%">
				<Button value="Back" id="BackButton" styleclass="Button_All"  type="submit">
      				<fmt:message key="Button.Back"/>
      			</Button>
				<Button value="Continue"  id="ContinueButton" styleclass="Button_All"  type="submit">
      				<fmt:message key="Button.Continue"/>
				</Button>
				<Button value="Cancel" id="CancelButton"  styleclass="Button_Cancel"   type="submit">
     				 <fmt:message key="Button.Cancel"/>
      			</Button>         
			</Panel>
		</Panel>
	</Panel>
 <mbaParams:mbparam/>
<mbaParams:sessionKey/>		
</Viewcontainer>
