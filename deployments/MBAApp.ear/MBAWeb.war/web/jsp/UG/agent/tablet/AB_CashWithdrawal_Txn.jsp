<%@ include file="AB_IncludeImports.jsp" %>
<Viewcontainer id="AB_CashWithdrawal_Txn" supportedorientation="all" stylesheet="AB_android_tablet_styles"  bgimagesrc="background_db.png">
    
    <mba:set var="title"><fmt:message key="HomePage.Cash.Withdrawal"/></mba:set>
    <jsp:include page="AB_Header.jsp" >
    	<jsp:param name="title" value="${title}"/>
	</jsp:include>
	
	<Panel id="LoginPanel"  styleclass="PanelStyle_cashtovoucher" sepspacing="0" >
		<Label styleclass="HeaderLabel"  id="HeaderLabel112" sepspacing="0" >
			<fmt:message key="HomePage.Cash.Withdrawal"/>
		</Label>

		<Panel id="LoginPanel" sepspacing="0" styleclass="TransactionPanelStyle123">
			
			<Panel id="LPanel" styleclass="TransactionPanelStyle_CW">
				<Image left="9%" top="3%" id="Headerimage1" imagesrc="step4_2.png" umeenabled="false"/>
			</Panel>
	
	    	<%@ include file="AB_Error.jsp"%> 	
	
			<Panel halign="center" id="LoginPanel" layout="vertical" top="25%"  sepspacing="0" styleclass="form_details"  >
	
	    		<Panel height="70" layout="horizontal" sepspacing="10" >
					<Label  id="CWTransactionLabel1"  styleclass="Label_Components">
						<fmt:message key="CashWithdrawal.FromAccount"/>
                	</Label>
                
                	<Select id="FromAccount"  width="48%" fontsize="15" placeholder="Select" viewmode="picker"  >
                		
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
			
				<Panel  height="70" layout="horizontal" sepspacing="10"  >
		        	<Label   id="CWTransactionLabel2" styleclass="Label_Components">
				    	<fmt:message key="CashWithdrawal.Amount"/>
			    	</Label>
			    
			     	<Label  id="CWTransactionLabel3" styleclass="Label_Components_One">
				    	<mba:out value="${sessionScope.loginVO.currencyCode}"/>
			    	</Label>
			    	<Input id="Amount" styleclass="Input_Style" value="<mbaParams:value key="Amount"/>"  maxlength="17"  type="number"  width="38%" />  
				
					<Input type="text" id="AmountCC" value="${sessionScope.loginVO.currencyCode}" hidden="1"/>
				
				</Panel>
			</Panel>
	
			<Panel layout="horizontal" id="Button_Panel" left="30%" top="85%" sepspacing="12">
				<Button value="Back" styleclass="Button_All"  id="BackButton"  type="submit">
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