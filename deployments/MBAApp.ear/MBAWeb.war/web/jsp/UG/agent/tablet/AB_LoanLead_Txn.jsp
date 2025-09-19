<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_LoanLead_Txn" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png"  >
	
	<mba:set var="title"><fmt:message key="HomePage.Initiate.Loan.Lead"/></mba:set>
    <jsp:include page="AB_Header.jsp" >
    	<jsp:param name="title" value="${title}"/>
	</jsp:include>
	
	<Panel id="LOPanel1" styleclass="PanelStyle_cashtovoucher" sepspacing="0">
	    
	    <Label styleclass="HeaderLabel" id="LOLabel1" sepspacing="0">
	        <fmt:message key="HomePage.Initiate.Loan.Lead"/>
	    </Label>
		
		<Panel id="LOPanel2" sepspacing="0" styleclass="TransactionPanelStyle123">
		
			<Panel id="LPanel" styleclass="TransactionPanelStyle_IL">
				<Image left="5%" top="3%" id="Headerimage1" imagesrc="step3_1.png" umeenabled="false"/>
        	</Panel>
        	
        	<%@ include file="AB_Error.jsp"%> 	
        	        	
        	<Panel halign="center"  id="LOPanel3" height="250" vscrollable="true" showscrollbar="true" layout="vertical" top="25%"  sepspacing="0" styleclass="form_details_Vou"  >
        	        	
				<Panel  height="50"  layout="horizontal"  sepspacing="10"  >
					<Label  id="LOLabel2"  styleclass="Label_Components">
						<fmt:message key="Loan.Lead.First.Name"/>
                	</Label>
                	<Input id="FirstName" value="<mbaParams:value key="FirstName"/>" autofocus="0" borderstyle="rounded" fontsize="15"  maxlength="50"  type="text" width="50%" />
				</Panel>			
			
				<Panel  height="50" layout="horizontal"  sepspacing="10">
					<Label id="LOLabel3" styleclass="Label_Components" >
						<fmt:message key="Loan.Lead.Last.Name"/>
                	</Label>
                	<Input id="LastName" value="<mbaParams:value key="LastName"/>" styleclass="Input_Style"  maxlength="50"  type="text"  width="50%" />
				</Panel>
			
				<Panel height="50" layout="horizontal"   sepspacing="10">
					<Label id="LOLabel4" styleclass="Label_Components" >
						<fmt:message key="Loan.Lead.Mobile.Number"/>
                	</Label>
                	<Label  id="CDTransactionLabel7" styleclass="Label_Components_one"   >
				        <mba:out value="${COUNTRY_CODE}"/>
			        </Label>
                	<Input id="CUST_MSISDN" value="<mbaParams:value key="CUST_MSISDN"/>" styleclass="Input_Style"  maxlength="10"  type="number" width="38%" />
				</Panel>
						
				<Panel  height="50" layout="horizontal"   sepspacing="10">
					<Label id="LOLabel5" styleclass="Label_Components" >
						<fmt:message key="LoanLead.IdentificationType"/>
                	</Label>
              		<Select id="IdentificationType" fontsize="15"  placeholder="Select" viewmode="picker"  width="48%">
                	
                		<mba:forEach items="${ValueObject8}" var="idt">
	                		<mba:set var="idtype"><mbaParams:value key="IdentificationType"/></mba:set>
	                		<Option id="abc" value="<mba:out value="${idt.name}"/>"
	                			<mba:if test='${idtype eq idt.name}'>
									selected="1"
								</mba:if>	
	    	            	><mba:out value="${idt.description}"/></Option>
	        	    	</mba:forEach>   
            		</Select>
				</Panel>
				<Panel height="50" layout="horizontal" sepspacing="10">
					<Label  id="LOLabel6" styleclass="Label_Components">
						<fmt:message key="LoanLead.IdentificationNumber"/>
                	</Label>
                	<Input id="IdentificationNo" value="<mbaParams:value key="IdentificationNo"/>" styleclass="Input_Style" maxlength="25"  type="text"  width="50%" />
				</Panel>
				<Panel  height="50" layout="horizontal"  sepspacing="10">
					<Label   id="LOLabel7" styleclass="Label_Components" >
						<fmt:message key="Lead.Origination.For"/>
                	</Label>
              		<Select id="AccountType" fontsize="15"  placeholder="Select" viewmode="picker"  width="48%">
                	
                		<mba:forEach items="${ValueObject7}" var="lof">
	                		<mba:set var="lofor"><mbaParams:value key="AccountType"/></mba:set>
	                		<Option value="<mba:out value="${lof.name}"/>"
	                			<mba:if test='${lofor eq lof.name}'>
									selected="1"
								</mba:if>	
	    	            	><mba:out value="${lof.description}"/></Option>
	        	    	</mba:forEach>   
            		</Select>
				</Panel>
			
			</Panel> 
			
			<Panel layout="horizontal" id="Button_Panel" left="35%" top="85%" sepspacing="12">
            	<Button value="Continue" id="HeaderLabel112" styleclass="Button_All"  type="submit">
                	<fmt:message key="Button.Continue"/>
            	</Button>
           		<Button value="Cancel"   id="HeaderLabel112" styleclass="Button_Cancel"  type="submit">
                	<fmt:message key="Button.Cancel"/>
            	</Button>
            </Panel>	
		</Panel>
	</Panel>
<mbaParams:mbparam/>
<mbaParams:sessionKey/>		
</Viewcontainer>
