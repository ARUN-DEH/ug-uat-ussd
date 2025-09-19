<%@ include file="AB_IncludeImports.jsp"%>
<mba:choose>
	<mba:when test='${OTP ge 3}'> 
 		<%@ include file="AB_AgentLogin.jsp"%>
	</mba:when>
	<mba:otherwise> 
<Viewcontainer id="AB_InterBankTransfer_Cnfm" supportedorientation="all" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png"  >

	<mba:set var="title"><fmt:message key="HomePage.Transfers"/></mba:set>
    <jsp:include page="AB_Header.jsp" >
    	<jsp:param name="title" value="${title}"/>
    </jsp:include> 
		
	<Panel id="IBTConfirmationPanel1" styleclass="PanelStyle_cashtovoucher" sepspacing="0" >
		<Label id="IBTConfirmationLabel1" sepspacing="0" styleclass="HeaderLabel">
			<fmt:message key="Transfer.InterBankTransfer"/>
		</Label>
			
		<Panel id="IBTConfirmationPanel2" sepspacing="0" styleclass="TransactionPanelStyle123">
		
			<Panel id="IBTConfirmationPanel3" styleclass="TransactionPanelStyle_Transfer12">
				<Image styleclass="Migration_Acc3" id="Headerimage1" imagesrc="step4_3.png" umeenabled="false" />
        	</Panel>
        	
        	<Panel id="error">
			<%@ include file="AB_Error.jsp"%>
			</Panel>     	
        	 
        	<Panel halign="center" id="IBTConfirmationPanel4" layout="horizontal"   sepspacing="0" styleclass="Migration_H4">       	
      
				<Panel   sepspacing="10" layout="vertical"  styleclass="Migration_T17" vscrollable="true" showscrollbar="true">
			 
			 	<Panel layout="horizontal" sepspacing="10" styleclass="Migration_T18">
		        	<Label id="IBTConfirmationLabel2" styleclass="Label_Components">
				    	<fmt:message key="Transfer.FromAccount"/>
			 		</Label>
			 		<Label id="IATConfirmationLabel3"  styleclass="Migration_Acc7">
						<mba:forEach items="${sessionScope.AccountsVO}" var="accounts">
					<mba:set var="FromAccount"><mbaParams:value key="FromAccount"/></mba:set>		
                				<mba:if test="${FromAccount eq accounts.value.acctNumber}">
	                				
	                					<mba:out value="${accounts.value.maskedAcctNumber}"/>
	                					
	                				</mba:if>
							
						 </mba:forEach>
                	</Label>
			 	</Panel>
			 
			 	<Panel layout="horizontal" sepspacing="10" styleclass="Migration_T18">
		         	<Label id="IBTConfirmationLabel4" styleclass="Label_HeaderComponents">
				    	<fmt:message key="Transfer.BeneficiaryDetails"/>
			 		</Label>
			 	</Panel>
			
			 	<Panel layout="horizontal"  styleclass="Migration_T18">
		        	<Label id="IBTConfirmationLabel5" styleclass="Label_Components_Bluecash">
				    	<fmt:message key="Transfer.Bank"/>
			    	</Label>
			    	
			    	<mba:set var="bank"><mbaParams:value key="Bank"/></mba:set>
				  <mba:forEach items="${ValueObject10}" var="banks">
			     	<mba:if test="${banks.name eq bank}">
			    	<Label id="IBTConfirmationLabel6" styleclass="Label_Components">
				    	<mba:out value="${banks.description}"/>
			    	</Label>
			    	</mba:if>
			    	</mba:forEach>
				</Panel>
				
				<Panel layout="horizontal"  styleclass="Migration_Scroll">
		        	<Label id="IBTConfirmationLabel5" styleclass="Label_Components_Bluecash">
				    	<fmt:message key="Transfer.BenificiaryName"/>
			    	</Label>
			    	<Label id="IBTConfirmationLabel6" styleclass="Label_Components">
				    	<mbaParams:value key="BenificiaryName"/>
			    	</Label>
				</Panel>
			
				<Panel layout="horizontal" sepspacing="10" styleclass="Migration_T18">
		        	<Label id="IBTConfirmationLabel7" styleclass="Label_Components_Bluecash">
				    	<fmt:message key="Transfer.ToAccount"/>
			    	</Label>
			     	<Label id="IBTConfirmationLabel8" styleclass="Label_Components">
				    	<mbaParams:value key="ToAccount"/>
			    	</Label>
				</Panel>
			
				<Panel layout="horizontal" sepspacing="10" styleclass="Migration_T18">
		        	<Label id="IBTConfirmationLabel9"  styleclass="Label_Components_Bluecash">
				    	<fmt:message key="Transfer.TransferAmount"/>
			    	</Label>
			    	<Label id="IBTConfirmationLabel11" styleclass="Label_Components_One">
				    	<mba:out value="${sessionScope.loginVO.currencyCode}"/>
			    	</Label>
			     	<Label id="IBTConfirmationLabel12" styleclass="Label_Components_Two">
				    	<mbaParams:value key="TransferAmount"/>
			    	</Label>
				</Panel>
			</Panel>
			  
			<Panel  styleclass="Migration_CD3" sepspacing="10" layout="vertical" >
				
				<Panel layout="horizontal" sepspacing="10" styleclass="Migration_T18">
		         	<Label id="IBTConfirmationLabel13" styleclass="Label_Components_Bluecash">
				    	<fmt:message key="Transfer.BankBranch"/>
			 		</Label>
			 				<mba:set var="bankbr"><mbaParams:value key="BankBr"/></mba:set>
				<mba:forEach items="${ValueObject7}" var="bankBrs">
				<mba:if test="${bankBrs.name eq bankbr}">
			 		<Label id="IBTConfirmationLabel14" styleclass="Label_Components">
				    	<mba:out value="${bankBrs.description}"/>
			 		</Label>
			 		</mba:if>
			 		</mba:forEach>
			 	</Panel>
			 
			  	<Panel layout="horizontal"  styleclass="Migration_Scroll">
		        	<Label id="IBTConfirmationLabel15" styleclass="Label_Components_Bluecash">
				    	<fmt:message key="Transfer.Reference"/>
			    	</Label>
			     	<Label id="IBTConfirmationLabel16" styleclass="Label_Components">
				    	<mbaParams:value key="Reference"/>
			    	</Label>
				</Panel>
			
				<Panel layout="horizontal" sepspacing="10" styleclass="Migration_Scroll">
		        	<Label id="IBTConfirmationLabel17" styleclass="Label_Components_Bluecash">
				    	<fmt:message key="Transfer.DepositorReference"/>
			    	</Label>
			     	<Label id="IBTConfirmationLabel18" styleclass="Label_Components">
				   		<mbaParams:value key="DepositorReference"/>
			    	</Label>
				</Panel>
				
				<Panel layout="horizontal" sepspacing="10" styleclass="Migration_Scroll">
		        	<Label id="IBTConfirmationLabel19" styleclass="Label_Components_Bluecash">
				    	<fmt:message key="OTP"/>
			    	</Label>
			     	 <Input id="OTP" styleclass="CR_OTP" maxlength="5" type="password" />  
				</Panel>
			</Panel>
			</Panel>
			 	
			<Panel halign="center" sepspacing="15" styleclass="Migration_CR12" layout="Horizontal">
				 <%@ include file="AB_DeliveryMechanism.jsp"%>
			</Panel>
				
			 <Panel layout="horizontal" id="IBTConfirmationPanel5" styleclass="Migration_CR13" sepspacing="12">
                <Button value="Back" id="BackButton" styleclass="Button_All" type="submit">
                	<fmt:message key="Button.Back"/>
                </Button>
                <Button value="Confirm" id="ContinueButton" styleclass="Button_All" type="submit">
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
