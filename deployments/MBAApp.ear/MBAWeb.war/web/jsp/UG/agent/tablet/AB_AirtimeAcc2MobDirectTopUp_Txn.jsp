<%@ include file="AB_IncludeImports.jsp" %>
<Viewcontainer id="AB_AirtimeAcc2MobDirectTopUp_Txn" supportedorientation="all" stylesheet="AB_android_tablet_styles"  bgimagesrc="background_db.png">

	<mba:set var="title"><fmt:message key="HomePage.Airtime.Top.Up"/></mba:set>
    <jsp:include page="AB_Header.jsp" >
    	<jsp:param name="title" value="${title}"/>
	</jsp:include> 
		
	<Panel id="ATMDirectTxnPanel1" styleclass="PanelStyle_cashtovoucher" sepspacing="0">
		<Label id="ATMDirectTxnLabel1" sepspacing="0" styleclass="HeaderLabel">
			<fmt:message key="Airtime.Acc2MobDirect"/>
		</Label>

		<Panel id="ATMDirectTxnPanel2" sepspacing="0" styleclass="TransactionPanelStyle123">
			
			<Panel id="ATMDirectTxnPanel3" styleclass="TransactionPanelStyle_Airtime12">
				<Image styleclass="Migration_Acc3" id="Headerimage1" imagesrc="step4_2.png" umeenabled="false"/>
			</Panel>
			
			<%@ include file="AB_Error.jsp"%>
	
			<Panel halign="center" id="ATMDirectTxnPanel4" layout="vertical"  sepspacing="0" styleclass="Migration_CR3">
	
	               <Panel styleclass="Migration_Acc4" layout="horizontal" sepspacing="10">
						<Label id="ATMDirectTxnLabel2"  styleclass="Label_Components">
							<fmt:message key="Transfer.FromAccount"/>
                		</Label>
                
                		<Select id="FromAccount"  styleclass="Migration_Acc11" fontsize="15" placeholder="Select" viewmode="picker"  >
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
						<Label  id="ATMDirectTxnLabel3" styleclass="Label_Components">
							<fmt:message key="Airtime.MNO"/>
                		</Label>
                
                		<Select id="MNO" fontsize="15" placeholder="Select" viewmode="picker" styleclass="Migration_Acc11">
    	            		<mba:forEach items="${ValueObject7}" var="wname">
        	          			<mba:set var="walletName"><mbaParams:value key="MNO"/></mba:set>
            	      			<Option value="<mba:out value="${wname.name}"/>" 
                	  			<mba:if test='${walletName eq wname.name}'>
                  					selected="1" 
                  				</mba:if>	
                  				><mba:out value="${wname.description}"/></Option>
                  			</mba:forEach>
                		</Select>
					</Panel>
					
					<Panel styleclass="Migration_Acc4" layout="horizontal" sepspacing="10">
						<Label id="ATMDirectTxnLabel4" styleclass="Label_Components">
							<fmt:message key="Airtime.MobileNo"/>
                		</Label>
                		<Label id="ATMDirectTxnLabel16" styleclass="Label_Components_one">
						    <mba:out value="${COUNTRY_CODE}"/>
					    </Label>
					    <Input id="BeneficiaryMobileNo" value="<mbaParams:value key="BeneficiaryMobileNo"/>" styleclass="Migration_CD4" maxlength="8" type="number" /> 
						</Panel>
					
					<Panel styleclass="Migration_Acc4" layout="horizontal" sepspacing="10">
		        		<Label  id="ATMDirectTxnLabel5" styleclass="Label_Components">
				    		<fmt:message key="Airtime.AirtimeValue"/>
			    		</Label>
			    		
			    		<Label id="SFTTransactionLabel5" styleclass="Label_Components_one">
				    		<mba:out value="${sessionScope.loginVO.currencyCode}"/>
			    		</Label>
			    
            			<Select id="Amount" fontsize="15" placeholder="Select" viewmode="picker" styleclass="Migration_AT4">
                			<Option value="-1"><fmt:message key="Select.Select"/></Option>
                			<mba:forEach items="${ValueObject10}" var="amounts">
	                			<mba:set var="amount"><mbaParams:value key="Amount"/></mba:set>
	                			<Option value="<mba:out value="${amounts.description}"/>"
	                			<mba:if test='${amount eq amounts.description}'>
									selected="1"
								</mba:if>	
	    	            		><mba:out value="${amounts.description}"/></Option>
	        	    		</mba:forEach>   
            			</Select>
            		
            			<Input type="text" id="AmountCC" value="${sessionScope.loginVO.currencyCode}" hidden="1"/>
            		
            		</Panel>
				</Panel>
					
            <Panel layout="horizontal" id="ATMDirectTxnPanel5" styleclass="Migration_CR13" sepspacing="12">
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