<%@ include file="AB_IncludeImports.jsp" %>
<Viewcontainer id="AB_AccountsMiniStatement_Txn" supportedorientation="all" stylesheet="AB_android_tablet_styles"  bgimagesrc="background_db.png">

	<mba:set var="title"><fmt:message key="HomePage.Accounts"/></mba:set>
    <jsp:include page="AB_Header.jsp" >
    	<jsp:param name="title" value="${title}"/>
	</jsp:include>
		
	<Panel id="MSTransactionPanel1" styleclass="PanelStyle_cashtovoucher" sepspacing="0" >
		<Label id="MSTransactionLabel1" sepspacing="0" styleclass="HeaderLabel">
			<fmt:message key="Accounts.MiniStatement"/>
		</Label>
			
		<Panel id="MSTransactionPanel2" sepspacing="0" styleclass="TransactionPanelStyle123">
			
			<Panel id="MSTransactionPanel3" styleclass="TransactionPanelStyle_Account12">
				<Image left="9%" top="3%" id="Headerimage1" imagesrc="step4_2.png" umeenabled="false" />
			</Panel>
			
			<%@ include file="AB_Error.jsp"%>
			
			<Panel halign="center" id="MSTransactionPanel4" layout="vertical" top="25%" sepspacing="0" styleclass="form_details">
	        	
	        	<Panel height="25%" layout="horizontal" sepspacing="10">
					<Label id="MSTransactionLabel2" styleclass="Label_Components">
						<fmt:message key="Accounts.FromAccount"/>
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
				
			</Panel>
			
           	<Panel layout="horizontal" id="MSTransactionPanel5" left="30%" top="85%" sepspacing="12">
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