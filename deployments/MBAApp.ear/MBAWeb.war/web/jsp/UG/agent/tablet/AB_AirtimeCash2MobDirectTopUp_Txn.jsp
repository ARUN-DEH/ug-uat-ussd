<%@ include file="AB_IncludeImports.jsp" %>
<Viewcontainer id="AB_AirtimeCash2MobDirectTopUp_Txn" supportedorientation="all" stylesheet="AB_android_tablet_styles"  bgimagesrc="background_db.png">

	<mba:set var="title"><fmt:message key="HomePage.Airtime.Top.Up"/></mba:set>
    <jsp:include page="AB_Header.jsp" >
    	<jsp:param name="title" value="${title}"/>
	</jsp:include> 
	
	<Panel id="CTMDirectTxnPanel1"  styleclass="PanelStyle_cashtovoucher" sepspacing="0" >
		<Label id="CTMDirectAuthLabel1" sepspacing="0" styleclass="HeaderLabel">
			<fmt:message key="Airtime.Cash2MobDirect"/>
		</Label>

		<Panel id="CTMDirectTxnPanel2" sepspacing="0" styleclass="TransactionPanelStyle123">
			
			<Panel id="CTMDirectTxnPanel3" styleclass="TransactionPanelStyle_Airtime12">
				<Image styleclass="Migration_CD1" id="Headerimage1" imagesrc="step3_1.png" umeenabled="false"/>
			</Panel>
	    	
	    	<%@ include file="AB_Error.jsp"%> 
			
			<Panel halign="center" id="CTMDirectTxnPanel4" layout="vertical"  sepspacing="0" styleclass="Migration_CR3">
	
				<Panel styleclass="Migration_Acc4" layout="horizontal" sepspacing="10">
					<Label id="CTMDirectAuthLabel2" styleclass="Label_Components">
						<fmt:message key="Airtime.MNO"/>
                	</Label>
                
                	<Select id="MNO"  placeholder="Select" fontsize="15" viewmode="picker" styleclass="Migration_T5">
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
					<Label id="CTMDirectTxnLabel3" styleclass="Label_Components">
						<fmt:message key="Airtime.MobileNo"/>
                	</Label>
                	
                    <Label id="CTMDirectTxnLabel6" styleclass="Label_Components_one">
				    	<mba:out value="${COUNTRY_CODE}"/>
			    	</Label>
			    		
			    	<Input id="BeneficiaryMobileNo" value="<mbaParams:value key="BeneficiaryMobileNo"/>" styleclass="Migration_CD4" maxlength="8" type="number" />  
				</Panel>
					
				<Panel  styleclass="Migration_Acc4" layout="horizontal" sepspacing="10">
		        	<Label id="CTMDirectTxnLabel4" styleclass="Label_Components">
				    	<fmt:message key="Airtime.AirtimeValue"/>
			    	</Label>
			    
			     	<Label id="CTMDirectTxnLabel5" styleclass="Label_Components_one">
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
           	
			<Panel layout="horizontal" id="CTMDirectTxnPanel5" styleclass="Migration_CR4" sepspacing="12">
               <Button value="Continue" id="ContinueButton" styleclass="Button_All"  type="submit">
                     <fmt:message key="Button.Continue"/>
                  </Button>
                  <Button value="Cancel" id="CancelButton" styleclass="Button_Cancel"  type="submit">
                     <fmt:message key="Button.Cancel"/>
                  </Button>
            </Panel>
             
		</Panel>
	</Panel>
	<mbaParams:mbparam/>
	<mbaParams:sessionKey/>	
</Viewcontainer>