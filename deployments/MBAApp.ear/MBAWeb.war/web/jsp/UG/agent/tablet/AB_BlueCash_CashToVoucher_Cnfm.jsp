<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_BlueCash_CashToVoucher_Cnfm" supportedorientation= "all" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png">

	<mba:set var="title"><fmt:message key="HomePage.Vouchers"/></mba:set>
    <jsp:include page="AB_Header.jsp" >
    	<jsp:param name="title" value="${title}"/>
	</jsp:include>
		
	<Panel id="CTVCnfmPanel1" styleclass="PanelStyle_cashtovoucher" sepspacing="0" >
		<Label id="CTVCnfmLabel1" sepspacing="0" styleclass="HeaderLabel">
			<fmt:message key="BlueCash.CashToVoucher"/>
		</Label>
		
		<Panel id="CTVCnfmPanel2" sepspacing="0" styleclass="TransactionPanelStyle123">
		
			<Panel id="CTVCnfmPanel3" styleclass="TransactionPanelStyle_5">
				<Image left="5%" top="3%" id="Headerimage1" imagesrc="step3_2.png" umeenabled="false"/>
        	</Panel>
        	
        	<Panel id="dummy">
			<%@ include file="AB_Error.jsp"%> 
			</Panel>    
        	
        	<Panel halign="center" id="CTVCnfmPanel4" height="165"  layout="vertical" top="25%"  sepspacing="0" styleclass="form_detailsCD"  >
        	
				<Panel hscrollable="true" showscrollbar="true" height="35" layout="horizontal" sepspacing="10" width="50%" styleclass="Migration_Scroll">
					<Label textalignment="left" id="CTVCnfmLabel2" styleclass="Label_Components_Bluecash">
						<fmt:message key="BlueCash.DepositorName"/>
                	</Label>
                	<Label textalignment="left" id="CTVCnfmLabel3" styleclass="Label_Components">
						<mbaParams:value key="IssuerName"/>
                	</Label>                
				</Panel>
			
				<Panel  height="35" layout="horizontal" sepspacing="10" width="50%">
					<Label id="CTVCnfmLabel4" styleclass="Label_Components_Bluecash">
						<fmt:message key="BlueCash.ID"/>
                	</Label>
                	<!--<Label id="CTVCnfmLabel5" styleclass="Label_Components">
						<mbaParams:value key="IdentificationType"/>
                	</Label> 
				-->
				 <mba:set var="IdentificationType"><mbaParams:value key="IdentificationType"/></mba:set>
						<mba:forEach items="${ValueObject8}" var="idt">
						<mba:if test="${idt.name eq IdentificationType}">
                    		<Label id="CTVCnfmLabel5" styleclass="Label_Components">
					    		<mba:out value="${idt.description}"/>
                    		</Label>
                    	</mba:if>
						</mba:forEach>
				</Panel>
			
				<Panel  height="35" layout="horizontal" sepspacing="10" width="50%" styleclass="Migration_Scroll">
					<Label id="CTVCnfmLabel6" styleclass="Label_Components_Bluecash">
						<fmt:message key="BlueCash.DepositorID"/>
                	</Label>
                	<Label id="CTVCnfmLabel7" styleclass="Label_Components">
						<mbaParams:value key="IssuerId"/>
                	</Label> 
				</Panel>
			
				<Panel  height="35" layout="horizontal" sepspacing="10" width="50%">
					<Label id="CTVCnfmLabel8" styleclass="Label_Components_Bluecash">
						<fmt:message key="BlueCash.DepositorMobile"/>
                	</Label>
                 	<Label id="CTVCnfmLabel9" styleclass="Label_Components_One">
				    	<mba:out value="${COUNTRY_CODE}"/>
			    	</Label>
                	<Label id="CTVCnfmLabel11" styleclass="Label_Components_Two">
						<mbaParams:value key="CUST_MSISDN"/>
                	</Label> 
				</Panel>
			</Panel>
							
			<Panel halign="center" id="LoginPanel" height="165"  layout="vertical" top="25%"  sepspacing="0" left="50%">
				
				<Panel  height="35" layout="horizontal" sepspacing="10" width="50%">
					<Label id="CTVCnfmLabel12" styleclass="Label_Components">
						<fmt:message key="BlueCash.BeneficiaryMobile"/>
                	</Label>
                	<Label id="CTVCnfmLabel13" styleclass="Label_Components_One">
				    	<mba:out value="${COUNTRY_CODE}"/>
			    	</Label>
                	<Label id="CTVCnfmLabel14" styleclass="Label_Components_Two">
						<mbaParams:value key="BeneficiaryMobileNo"/>
                	</Label> 
				</Panel>
			
				<Panel height="35" layout="horizontal" sepspacing="10" width="50%">
					<Label id="CTVCnfmLabel15" styleclass="Label_Components">
						<fmt:message key="BlueCash.VoucherAmt"/>
                	</Label>
			     	<Label id="CTVCnfmLabel16" styleclass="Label_Components_One">
				      	<mba:out value="${sessionScope.loginVO.currencyCode}"/>
			    	</Label>
                	<Label id="CTVCnfmLabel17" styleclass="Label_Components_Two">
						<mbaParams:value key="Amount"/>
                	</Label> 
				</Panel>	
				
				<Panel  height="35" layout="horizontal" sepspacing="10" width="50%">
					<Label id="CTVCnfmLabel18" styleclass="Label_Components">
						<fmt:message key="BlueCash.Voucher.Charges"/>
                	</Label>
			     	<Label id="CTVCnfmLabel19" styleclass="Label_Components_One">
				      	<mba:out value="${sessionScope.loginVO.currencyCode}"/>
			    	</Label>
			    
                	<Label id="CTVCnfmLabel21" styleclass="Label_Components_Two">
						<mba:out value="${ValueObject2.charges}"/>
                	</Label> 
				</Panel>
				
				<Panel  height="35" layout="horizontal" sepspacing="10" width="50%">
					<Label id="CTVCnfmLabel22" styleclass="Label_Components">
						<fmt:message key="BlueCash.Voucher.TransferCharges"/>
                    </Label>
			     	<Label id="CTVCnfmLabel23" styleclass="Label_Components_One">
				     	<mba:out value="${sessionScope.loginVO.currencyCode}"/>
			    	</Label>
			    		<mba:set var="amt"><mbaParams:value key="Amount"/></mba:set>
				<mba:set var="charges"><mba:out value="${ValueObject2.charges}"/></mba:set>
                	<Label id="CTVCnfmLabel24" styleclass="Label_Components_Two">
						<mba:out value="${amt+charges}"/>
                	</Label> 
				</Panel>		
          	</Panel>
          	
         	<Panel halign="center" sepspacing="15" styleclass="Migration_A2V"  layout="horizontal"   width="100%">
          	 
          		<Panel width="25%">
					<Label top="16%" styleclass="30DSMessage1" id="CTVCnfmLabel25" >
						<fmt:message key="Message.a"/>
					</Label>
					<Label top="33%" styleclass="30DSMessage1" id="CTVCnfmLabel126" >
						<fmt:message key="Message.b"/>
					</Label>
				</Panel>
				
				<Panel width="15%" halign="center">
					<mba:set var="selected"><fmt:message key="EmailCheckBox"/></mba:set>
					<Panel top="0">
						
						
						<mba:if test ="${selected eq '1'}">
							<mba:set var="check" value="1"></mba:set>
						</mba:if>
						
						<Input  name="EmailCheckBox" styleclass="Migration_30DSMessage" type="radio" left="10%" checked="${check}" value="1"/>
						<Label left="45%" top="10%" styleclass="30DSMessage1" id="CTVCnfmLabel27" >
							<fmt:message key="Message.Email"/>
						</Label>
					</Panel>
					
					<Panel top="35%">
						
						<mba:choose>
							<mba:when test="${selected eq '1'}">
								<mba:set var="check" value="0"></mba:set>
							</mba:when>
							<mba:otherwise>
								<mba:set var="check" value="1"></mba:set>
							</mba:otherwise>
						</mba:choose>
						
						<Input name="EmailCheckBox" styleclass="Migration_30DSMessage"  type="radio" left="10%" checked="${check}" value="2"/>
						<Label left="45%" top="10%" styleclass="30DSMessage1" id="CTVCnfmLabel28" >
							<fmt:message key="Message.SMS"/>
						</Label>
					</Panel>
				</Panel>
				
				<Panel halign="right" width="50%">
					<Input id="Email"  styleclass="Input_Style" height="35%"  placeholder="Enter beneficiary Email" width="50%" maxlength="50" type="text"/>
					<Input id="IssuerEmail"  styleclass="Input_Style" height="35%" left="52%"  placeholder="Enter Issuer Email" width="50%" maxlength="50" type="text"/>
				</Panel>
				
			</Panel>
          	
          	<Panel layout="horizontal" id="CTVCnfmPanel5" left="30%" top="85%" sepspacing="12">
           		<Button value="Back"   styleclass="Button_All"  id="BackButton"  type="submit">
                	<fmt:message key="Button.Back"/>
                </Button>
                <Button value="Continue"  id="ContinueButton" styleclass="Button_All"   type="submit">
                    <fmt:message key="Button.Continue"/>
                </Button>
                <Button value="Cancel"  id="CancelButton" styleclass="Button_Cancel"  type="submit">
                    <fmt:message key="Button.Cancel"/>
                </Button>         
            </Panel>
		</Panel>
	</Panel>
	<mbaParams:mbparam/>
	<mbaParams:sessionKey/>		
</Viewcontainer>
