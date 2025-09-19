<%@ include file="AB_IncludeImports.jsp" %>
<Viewcontainer id="AB_SelfFundTransfer_Txn" supportedorientation="all" stylesheet="AB_android_tablet_styles"  bgimagesrc="background_db.png">

	<mba:set var="title"><fmt:message key="HomePage.Transfers"/></mba:set>
    <jsp:include page="AB_Header.jsp" >
    	<jsp:param name="title" value="${title}"/>
	</jsp:include> 
		
	<Panel id="SFTTransactionPanel1" styleclass="PanelStyle_cashtovoucher" sepspacing="0" >
		<Label id="SFTTransactionLabel1" sepspacing="0" styleclass="HeaderLabel">
			<fmt:message key="Transfer.SelfFundTransfer"/>
		</Label>
			
		<Panel id="SFTTransactionPanel2" sepspacing="0" styleclass="TransactionPanelStyle123">
			
			<Panel id="SFTTransactionPanel3" styleclass="TransactionPanelStyle_Transfer12">
				<Image styleclass="Migration_Acc3" id="Headerimage1" imagesrc="step4_2.png" umeenabled="false" />
			</Panel>
			
			<%@ include file="AB_Error.jsp"%>
			
			<Panel halign="center" id="SFTTransactionPanel4" layout="vertical"  sepspacing="0" styleclass="Migration_CR3">
	        	
	        	<Panel styleclass="Migration_Acc4" layout="horizontal" sepspacing="10">
					<Label id="SFTTransactionLabel2" styleclass="Label_Components">
						<fmt:message key="Transfer.FromAccount"/>
                	</Label>
                
                	<Select id="FromAccount"  styleclass="Migration_T5" fontsize="15" placeholder="Select" viewmode="picker"  >
                		<mba:forEach items="${sessionScope.AccountsVO}" var="accounts">
	                		<mba:set var="account"><mbaParams:value key="FromAccount"/></mba:set>
	                		<Option value="<mba:out value="${accounts.key}"/>"
	                			<mba:if test='${account eq accounts.value.acctIndex}'>
									selected="1"
								</mba:if>	
	    	            	><mba:out value="${accounts.value.maskedAcctNumber}"/></Option>
	        	    	</mba:forEach>   
            		</Select>  
				</Panel>
					
				<Panel styleclass="Migration_Acc4" layout="horizontal" sepspacing="10">
					<Label id="SFTTransactionLabel3" styleclass="Label_Components">
						<fmt:message key="Transfer.ToAccount"/>
                	</Label>
                
                	<Select id="ToAccount" styleclass="Migration_T5" fontsize="15" placeholder="Select" viewmode="picker"  >
                		
                		<mba:forEach items="${sessionScope.AccountsVO}" var="toAccounts">
	                		<mba:set var="toAccount"><mbaParams:value key="ToAccount"/></mba:set>
	                		<Option value="<mba:out value="${toAccounts.key}"/>"
	                			<mba:if test='${toAccount eq toAccounts.value.acctIndex}'>
									selected="1"
								</mba:if>	
	    	            	><mba:out value="${toAccounts.value.maskedAcctNumber}"/></Option>
	        	    	</mba:forEach>   
            		</Select>
				</Panel>
					
				<Panel styleclass="Migration_Acc4" layout="horizontal" sepspacing="10">
		        	<Label id="SFTTransactionLabel4" styleclass="Label_Components">
				    	<fmt:message key="Transfer.TransferAmount"/>
			    	</Label>
			    
			     	<Label id="SFTTransactionLabel5" styleclass="Label_Components_one">
				    	<mba:out value="${sessionScope.loginVO.currencyCode}"/>
			    	</Label>
			    	<Input id="TransferAmount" value="<mbaParams:value key="TransferAmount"/>" styleclass="Migration_CD4" maxlength="17" type="number" />  
					
					<Input type="text" id="AmountCC" value="${sessionScope.loginVO.currencyCode}" hidden="1"/>
									
				</Panel>
					
				<Panel styleclass="Migration_Acc4" layout="horizontal" sepspacing="10">
					<Label id="SFTTransactionLabel6" styleclass="Label_Components">
						<fmt:message key="Transfer.Reference"/>
                	</Label>
                
                	<Input id="Reference" value="<mbaParams:value key="Reference"/>" styleclass="Migration_T4"  maxlength="25" type="text"/>
				</Panel>
			</Panel>		
					
           	<Panel layout="horizontal" id="SFTTransactionPanel5" styleclass="Migration_CR13" sepspacing="12">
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