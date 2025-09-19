<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_InterBankTransfer_Txn" supportedorientation="all" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png"  >

	<mba:set var="title"><fmt:message key="HomePage.Transfers"/></mba:set>
    <jsp:include page="AB_Header.jsp" >
    	<jsp:param name="title" value="${title}"/>
    </jsp:include> 
		
	<Panel id="IBTTransactionPanel1" styleclass="PanelStyle_cashtovoucher" sepspacing="0" >
		<Label id="IBTTransactionLabel1" sepspacing="0" styleclass="HeaderLabel">
			<fmt:message key="Transfer.InterBankTransfer"/>
		</Label>
				
		<Panel id="IBTTransactionPanel2" sepspacing="0" styleclass="TransactionPanelStyle123">
		
			<Panel id="IBTTransactionPanel3" styleclass="TransactionPanelStyle_Transfer12">
				<Image styleclass="Migration_Acc3" id="Headerimage1" imagesrc="step4_2.png" umeenabled="false" />
        	</Panel>
        	
        	<%@ include file="AB_Error.jsp"%>	        	
        	
        	 <Panel halign="center" id="IBTTransactionPanel4" layout="horizontal" sepspacing="0" styleclass="Migration_T10">       	
      
			 <Panel   sepspacing="10" layout="vertical" styleclass="Migration_T11" vscrollable="true" showscrollbar="true">
			 
			 	<Panel layout="horizontal" styleclass="Migration_Acc4">
		        	<Label id="IBTTransactionLabel2" styleclass="Label_Components">
				    	<fmt:message key="Transfer.FromAccount"/>
			    	</Label>
			    	
			    	<Select id="FromAccount"   width="42%" fontsize="15" placeholder="Select" viewmode="picker">
                		<mba:forEach items="${sessionScope.AccountsVO}" var="accounts">
	                		<mba:set var="account"><mbaParams:value key="FromAccount"/></mba:set>
	                		<Option value="<mba:out value="${accounts.value.acctNumber}"/>"
	                			<mba:if test='${account eq accounts.value.acctNumber}'>
									selected="1"
								</mba:if>	
	    	            	><mba:out value="${accounts.value.maskedAcctNumber}"/></Option>
	        	    	</mba:forEach>   
            		</Select> 
                		
				</Panel>
			 
			 	<Panel layout="horizontal" sepspacing="10" styleclass="Migration_T7">
		        	<Label id="IBTTransactionLabel3" styleclass="Label_HeaderComponents">
				    	<fmt:message key="Transfer.BeneficiaryDetails"/>
			    	</Label>
	                		<mba:set var="bank"><mbaParams:value key="Bank"/></mba:set>
	                		<Option value="<mba:out value="${banks.name}"/>"
	                			<mba:if test='${bank eq banks.name}'>
									selected="1"
								</mba:if>	
	    	            	><mba:out value="${banks.description}"/></Option>
	        	    	</mba:forEach>   
			 	</Panel>
			
			 	<Panel layout="horizontal" styleclass="Migration_Acc4">
		        	<Label id="IBTTransactionLabel4" styleclass="Label_Components">
				    	<fmt:message key="Transfer.Bank"/>
			    	</Label>
			    	<Select id="Bank" fontsize="15"  viewmode="picker"  width="40%">
			    	<Option value="-1"><fmt:message key="Select.Select"/></Option>
                		<mba:forEach items="${ValueObject10}" var="banks">
            		</Select>    
				</Panel>
				
				<Panel layout="horizontal" sepspacing="10" styleclass="Migration_Acc4">
		        	<Label id="IBTTransactionLabel5" styleclass="Label_Components">
				    	<fmt:message key="Transfer.BenificiaryName"/>
			    	</Label>
			    	<Input id="BenificiaryName" value="<mbaParams:value key="BenificiaryName"/>" styleclass="Migration_CD4" maxlength="50" type="text" />  
				</Panel>
			
				<Panel layout="horizontal" sepspacing="10" styleclass="Migration_Acc4">
		        	<Label id="IBTTransactionLabel5" styleclass="Label_Components">
				    	<fmt:message key="Transfer.ToAccount"/>
			    	</Label>
			    	<Input id="ToAccount" value="<mbaParams:value key="ToAccount"/>" styleclass="Migration_CD4" maxlength="16" type="text" />  
				</Panel>
			
				<Panel layout="horizontal" sepspacing="10" styleclass="Migration_Acc4">
		        	<Label id="IBTTransactionLabel6" styleclass="Label_Components">
				    	<fmt:message key="Transfer.TransferAmount"/>
			    	</Label>
			    
			     	<Label id="IBTTransactionLabel7" styleclass="Label_Components_One">
				    	<mba:out value="${sessionScope.loginVO.currencyCode}"/>
			    	</Label>
			    	
			    	<Input id="TransferAmount" value="<mbaParams:value key="TransferAmount"/>" styleclass="Migration_CD5" maxlength="16" type="number" />  
				
					<Input type="text" id="AmountCC" value="${sessionScope.loginVO.currencyCode}" hidden="1"/>
				
				</Panel>
			</Panel>
			
			<Panel   sepspacing="10" height="100%" top="30%" width="50%" left="55%">
				<Panel layout="horizontal" sepspacing="10" height="15%" top="0%">
					<Label id="IBTTransactionLabel8" styleclass="Label_Components">
				    	<fmt:message key="Transfer.ShowBranches.Desc"/>
			    	</Label>
					<Button value="ListBranches" styleclass="Button_All" id="BackButton" type="submit">
                		<fmt:message key="Transfer.ShowBranches"/>
                	</Button>
				</Panel>
				
				
				<Panel layout="horizontal" sepspacing="10"  height="10%" top="23%">
		        	<Label id="IBTTransactionLabel8" styleclass="Label_Components">
				    	<fmt:message key="Transfer.BankBranch"/>
			    	</Label>
			    	<Select id="BankBr" fontsize="15" placeholder="Select" viewmode="picker"  width="40%">
			    	    		<Option value="-1"			
	    	            	><mba:out value="Select"/></Option>
                		<mba:forEach items="${ValueObject7}" var="bankBrs">
	                		<mba:set var="bankBr"><mbaParams:value key="BankBr"/></mba:set>
	                		<Option value="<mba:out value="${bankBrs.name}"/>"
	                			<mba:if test='${bankBr eq bankBrs.name}'>
									selected="1"
								</mba:if>	
	    	            	><mba:out value="${bankBrs.description}"/></Option>
	        	    	</mba:forEach>   
            		</Select>    
				</Panel>
			
				<Panel layout="horizontal" styleclass="Migration_T15">
		        	<Label id="IBTTransactionLabel9" styleclass="Label_Components">
				    	<fmt:message key="Transfer.Reference"/>
			    	</Label>
			    	<Input id="Reference" value="<mbaParams:value key="Reference"/>" styleclass="Migration_CD4" maxlength="25" type="text"  />  
				</Panel>
			
				<Panel layout="horizontal" styleclass="Migration_T16">
		        	<Label id="IBTTransactionLabel11" styleclass="Label_Components">
				    	<fmt:message key="Transfer.DepositorReference"/>
			    	</Label>
			    	<Input id="DepositorReference" value="<mbaParams:value key="DepositorReference"/>" styleclass="Migration_CD4" maxlength="50" type="text" />  
				</Panel>
			</Panel>
			</Panel>
			
          	<Panel layout="horizontal" id="IBTTransactionPanel5" styleclass="Migration_CR13" sepspacing="12">
                <Button value="Back" styleclass="Button_All" id="BackButton" type="submit">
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
