<%@ include file="AB_IncludeImports.jsp" %>
<Viewcontainer id="AB_InterAccountTransfer_Txn" supportedorientation="all" stylesheet="AB_android_tablet_styles"  bgimagesrc="background_db.png">

	<mba:set var="title"><fmt:message key="HomePage.Transfers"/></mba:set>
    <jsp:include page="AB_Header.jsp" >
    	<jsp:param name="title" value="${title}"/>
    </jsp:include> 
		
	<Panel id="IATTransactionPanel1" styleclass="PanelStyle_cashtovoucher" sepspacing="0" >
		<Label id="IATTransactionLabel1" sepspacing="0" styleclass="HeaderLabel">
			<fmt:message key="Transfer.InterAccountTransfer"/>
		</Label>
		
		<Panel id="IATTransactionPanel2" sepspacing="0" styleclass="TransactionPanelStyle123">
			
			<Panel id="IATTransactionPanel3" styleclass="TransactionPanelStyle_Transfer12">
				<Image styleclass="Migration_Acc3" id="Headerimage1" imagesrc="step4_2.png" umeenabled="false" />
			</Panel>
			
			<%@ include file="AB_Error.jsp"%>
			
			<Panel halign="center" id="IATTransactionPanel4" layout="vertical"  sepspacing="0" styleclass="Migration_CR3">
	        	
	        	<Panel styleclass="Migration_Acc4" layout="horizontal" sepspacing="10">
					<Label id="IATTransactionLabel2" styleclass="Label_Components">
						<fmt:message key="Transfer.FromAccount"/>
                	</Label>
                	
                	<Select id="FromAccount" fontsize="15" styleclass="Migration_T5" placeholder="Select" viewmode="picker"  >
                		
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
					
				<Panel styleclass="Migration_Acc4" layout="horizontal" sepspacing="10">
					<Label id="IATTransactionLabel3" styleclass="Label_Components">
						<fmt:message key="Transfer.ToAccount"/>
                	</Label>
                	<Input id="ToAccount" value="<mbaParams:value key="ToAccount"/>" styleclass="Migration_CW4" maxlength="16" type="text" />  
				</Panel>
					
				<Panel styleclass="Migration_Acc4" layout="horizontal" sepspacing="10">
		        	<Label id="IATTransactionLabel4" styleclass="Label_Components">
				    	<fmt:message key="Transfer.TransferAmount"/>
			    	</Label>
			    
			     	<Label id="IATTransactionLabel5" styleclass="Label_Components_One">
				    	<mba:out value="${sessionScope.loginVO.currencyCode}"/>
			    	</Label>
			    		
			    	<Input id="TransferAmount" value="<mbaParams:value key="TransferAmount"/>" styleclass="Migration_CW4" maxlength="17" type="number" />  
				
					<Input type="text" id="AmountCC" value="${sessionScope.loginVO.currencyCode}" hidden="1"/>
				
				</Panel>
					
				<Panel styleclass="Migration_Acc4" layout="horizontal" sepspacing="10">
					<Label id="IATTransactionLabel6" styleclass="Label_Components">
						<fmt:message key="Transfer.FromAccountReference"/>
                	</Label>
                
                	<Input id="FromAccountReference" value="<mbaParams:value key="FromAccountReference"/>" styleclass="Migration_T4"  maxlength="25" type="text" />
				</Panel>
					
				<Panel styleclass="Migration_Acc4" layout="horizontal" sepspacing="10">
					<Label id="IATTransactionLabel7" styleclass="Label_Components">
						<fmt:message key="Transfer.ToAccountReference"/>
                	</Label>
                
                	<Input id="ToAccountReference" value="<mbaParams:value key="ToAccountReference"/>" styleclass="Migration_T4"  maxlength="25" type="text" />
				</Panel>
			</Panel>
					
           	<Panel layout="horizontal" id="IATTransactionPanel5" styleclass="Migration_CR13" sepspacing="12">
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