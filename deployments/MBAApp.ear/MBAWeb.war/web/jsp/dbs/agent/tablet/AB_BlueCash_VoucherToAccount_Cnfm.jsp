<%@ include file="AB_IncludeImports.jsp"%>
<mba:choose>
	<mba:when test='${VOUCHER_PIN ge 3}'> 
 		<%@ include file="AB_AgentLogin.jsp"%>
	</mba:when>
	<mba:otherwise> 
<Viewcontainer id="AB_BlueCash_VoucherToAccount_Cnfm" supportedorientation= "all" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png"  >

	<mba:set var="title"><fmt:message key="HomePage.Vouchers"/></mba:set>
    <jsp:include page="AB_Header.jsp" >
    	<jsp:param name="title" value="${title}"/>
	</jsp:include>
	
	<Panel id="VTACnfmPanel1" styleclass="PanelStyle_cashtovoucher" sepspacing="0" >
		<Label id="VTACnfmLabel1" sepspacing="0" styleclass="HeaderLabel">
			<fmt:message key="BlueCash.VoucherToAccount"/>
		</Label>
		
		<Panel id="VTACnfmPanel2" sepspacing="0" styleclass="TransactionPanelStyle123"  >
		
			<Panel id="VTACnfmPanel3" styleclass="TransactionPanelStyle_5">
				<Image styleclass="Migration_CD1" id="Headerimage1" imagesrc="step3_2.png" umeenabled="false"/>
        	</Panel>
        	
        	<Panel id="dummy">
			<%@ include file="AB_Error.jsp"%> 
			</Panel>
        	
			<Panel halign="center" id="VTACnfmPanel4" layout="horizontal" sepspacing="0" styleclass="Migration_CD2"  >       	
      
				<Panel   vscrollable="true" showscrollbar="true" sepspacing="10" layout="vertical" styleclass="Migration_V15" >
					
					<Panel styleclass="Migration_V11">
			    		<Label styleclass="Label_DM2" id="VTACnfmLabel2"  valign="middle" halign="left" >
				    		<fmt:message key="CashDepositTxn.BeneficiaryDetails"/>
			    		</Label>
			 		</Panel>
			 	
			 		<Panel layout="horizontal" styleclass="Migration_CD7">
		        		<Label id="VTACnfmLabel5" styleclass="Label_Components_Bluecash">
				    		<fmt:message key="BlueCash.BeneficiaryIdType"/>
			    		</Label>
			    		<Label id="VTACnfmLabel6" styleclass="Label_Components">
				    		<mbaParams:value key="BIDType"/>
			    		</Label>
					</Panel>
			
					<Panel layout="horizontal" sepspacing="10" styleclass="Migration_CD7">
		        		<Label id="VTACnfmLabel7" styleclass="Label_Components_Bluecash">
				    		<fmt:message key="BlueCash.BeneficiaryID"/>
			    		</Label>
			     		<Label id="VTACnfmLabel8" styleclass="Label_Components">
				      		<mbaParams:value key="BeneficiaryID"/>
			    		</Label>
					</Panel>
					
					<Panel layout="horizontal" sepspacing="10" styleclass="Migration_CD7">
		        		<Label id="VTACnfmLabel9" styleclass="Label_Components_Bluecash">
				    		<fmt:message key="BlueCash.BeneficiaryAccount"/>
			    		</Label>
			     		<Label id="VTACnfmLabel11" styleclass="Label_Components">
				     		<mbaParams:value key="UniqueIdentifier"/>
			    		</Label>
					</Panel>
			
					<Panel layout="horizontal" sepspacing="10" styleclass="Migration_CD7">
		        		<Label id="VTACnfmLabel12" styleclass="Label_Components_Bluecash">
				    		<fmt:message key="BlueCash.BeneficiaryMobile"/>
			    		</Label>
			    
			     		<Label id="VTACnfmLabel13" styleclass="Label_Components_One">
				    		<mba:out value="${COUNTRY_CODE}"/>
			    		</Label>
			    
			     		<Label id="VTACnfmLabel14" styleclass="Label_Components_Two">
				    		<mbaParams:value key="BeneficiaryMobileNo"/>
			    		</Label>
					</Panel>
			 	</Panel>
			  		
			  	<Panel   sepspacing="10" layout="vertical"  styleclass="Migration_CD3">
			  		<Panel styleclass="Migration_V11">
			    		<Label styleclass="Label_DM2" id="VTACnfmLabel15"  valign="middle" halign="left">
				    		<fmt:message key="CashDepositTxn.DepositorDetails"/>
			    		</Label>
			 		</Panel>
			 
			  		<Panel layout="horizontal"  styleclass="Migration_CD7">
		        		<Label id="VTACnfmLabel16" styleclass="Label_Components">
				    		<fmt:message key="BlueCash.VoucherCode"/>
			    		</Label>
			     		<Label id="VTACnfmLabel17" styleclass="Label_Components">
				    		<mbaParams:value key="VoucherCode"/>
			    		</Label>
					</Panel>
			
					<Panel  styleclass="Migration_LO6" layout="horizontal" sepspacing="10">
						<Label id="VTACnfmLabel18" styleclass="Label_Components">
							<fmt:message key="BlueCash.VoucherAmt"/>
                		</Label>
                  
			     		<Label id="VTACnfmLabel19" styleclass="Label_Components_One">
				      		<mba:out value="${sessionScope.loginVO.currencyCode}"/>
			    		</Label>
                		<Label id="VTACnfmLabel21" styleclass="Label_Components_Two">
					  		<mba:out value="${ValueObject1.amount}"/> 
                		</Label> 
					</Panel>
			
					<Panel layout="horizontal" sepspacing="10" styleclass="Migration_CR11">
		        		<Label id="VTACnfmLabel22" styleclass="Label_Components">
				    		<fmt:message key="BlueCash.VoucherPin"/>
			    		</Label>
			    		<Input id="VoucherPin" styleclass="Migration_CW1" maxlength="5" type="password" />
			    		<Input type="text" id="BeneficiaryName" value="${ValueObject3.firstName}" hidden="1"/>
					</Panel>
				</Panel>
			</Panel>
			 	
			<Panel halign="center" sepspacing="15"  layout="horizontal"  styleclass="Migration_V16">
				<Panel styleclass="Migration_Acc16">
					<Label  styleclass="Migration_V5" id="VTACnfmLabel23">
						<fmt:message key="Message.a"/>
					</Label>
					<Label  styleclass="Migration_V6" id="VTACnfmLabel24" >
						<fmt:message key="Message.b"/>
					</Label>
				</Panel>
				
				<Panel styleclass="Migration_Acc19" halign="center">
					<mba:set var="selected"><fmt:message key="EmailCheckBox"/></mba:set>
					<Panel styleclass="Migration_Acc20">
						
						<mba:set var="check" value="0"></mba:set> 
						<mba:if test ="${selected eq '1'}">
							<mba:set var="check" value="1"></mba:set>
						</mba:if>
						
						<Input  name="EmailCheckBox" type="radio" styleclass="Migration_Acc21" checked="${check}" value="1"/>
						<Label styleclass="Migration_Acc18" id="CTVCnfmLabel27" >
							<fmt:message key="Message.Email"/>
						</Label>
					</Panel>
					
					<Panel styleclass="Migration_V7">
						<mba:set var="check" value="1"></mba:set> 
						<mba:choose>
							<mba:when test="${selected eq '1'}">
								<mba:set var="check" value="0"></mba:set>
							</mba:when>
							<mba:otherwise>
								<mba:set var="check" value="1"></mba:set>
							</mba:otherwise>
						</mba:choose>
						
						<Input  name="EmailCheckBox" type="radio" styleclass="Migration_Acc21" checked="${check}" value="2"/>
						<Label  styleclass="Migration_Acc18" id="CTVCnfmLabel28" >
							<fmt:message key="Message.SMS"/>
						</Label>
					</Panel>
				</Panel>

				<Panel halign="right" styleclass="Migration_MP21">
					<Input id="Email" <%-- value="<mbaParams:value key="Email"/>" --%> styleclass="Migration_V14"  placeholder="Beneficiary Email ID"  maxlength="50" type="text"/>
					<Input id="IssuerEmail" <%-- value="<mbaParams:value key="IssuerEmail"/>"  --%> styleclass="Migration_V9"  placeholder="Issuer Email ID"  maxlength="50" type="text"/>
				</Panel>
			</Panel>
			
			<Panel layout="horizontal" id="VTACnfmPanel5" styleclass="Migration_CR13" sepspacing="12">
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
</mba:otherwise>
</mba:choose>
