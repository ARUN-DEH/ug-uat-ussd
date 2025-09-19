<%@ include file="AB_IncludeImports.jsp"%>
<Viewcontainer id="AB_BlueCash_CashToVoucher_Txn" supportedorientation= "all" stylesheet="AB_android_tablet_styles" bgimagesrc="background_db.png"  >

	<mba:set var="title"><fmt:message key="HomePage.Vouchers"/></mba:set>
    <jsp:include page="AB_Header.jsp" >
    	<jsp:param name="title" value="${title}"/>
	</jsp:include>
		
	<Panel id="CTVTxnPanel1" styleclass="PanelStyle_cashtovoucher" sepspacing="0" >	
		<Label id="CTVTxnLabel1" sepspacing="0" styleclass="HeaderLabel">
			<fmt:message key="BlueCash.CashToVoucher"/>
		</Label>
		
		<Panel id="CTVTxnPanel2" sepspacing="0" styleclass="TransactionPanelStyle123">
			
			<Panel id="CTVTxnPanel3" styleclass="TransactionPanelStyle_5">
				<Image styleclass="Migration_CD1" id="Headerimage1" imagesrc="step3_1.png" umeenabled="false"/>
        	</Panel>
        	
        		<Panel id="dummy">
			<%@ include file="AB_Error.jsp"%> 
			</Panel>    	
        	        	
        	<Panel halign="center" id="CTVTxnPanel4" layout="horizontal"  sepspacing="0" styleclass="Migration_T10">       	
		      
					 <Panel  sepspacing="10" layout="vertical" styleclass="Migration_T11" >
					 
					 	<Panel layout="horizontal" styleclass="Migration_Acc4">
				        	<Label id="CTVTxnLabel2" styleclass="Label_Components">
						    	<fmt:message key="BlueCash.DepositorName"/>
					    	</Label>
					    	<Input id="IssuerName" value="<mbaParams:value key="IssuerName"/>" styleclass="Migration_CD4" maxlength="35" type="text" />  
						</Panel>
					
					 	<Panel layout="horizontal"  styleclass="Migration_Acc4">
				        	<Label id="CTVTxnLabel3" styleclass="Label_Components">
						    	<fmt:message key="BlueCash.ID"/>
					    	</Label>
					    	<Select id="IdentificationType" fontsize="15" placeholder="Select" viewmode="picker"  width="40%">
		                		<mba:forEach items="${ValueObject8}" var="idt">
	                				<mba:set var="idtype"><mbaParams:value key="IdentificationType"/></mba:set>
	                				<Option id="abc" value="<mba:out value="${idt.name}"/>"
	                					<mba:if test='${idtype eq idt.name}'>
											selected="1"
										</mba:if>	
	    	            			><mba:out value="${idt.description}"/></Option>
	        	    			</mba:forEach>    
		            		</Select>    
						</Panel>
					
						<Panel layout="horizontal" sepspacing="10" styleclass="Migration_Acc4">
				        	<Label id="CTVTxnLabel4" styleclass="Label_Components">
						    	<fmt:message key="BlueCash.DepositorID"/>
					    	</Label>
					    	<Input id="IssuerId" value="<mbaParams:value key="IssuerId"/>" styleclass="Migration_CD4" maxlength="25" type="text" />  
						</Panel>
						
					</Panel>
					
					<Panel   sepspacing="10" layout="vertical" styleclass="Migration_V10">
						
						<Panel layout="horizontal" sepspacing="10" styleclass="Migration_Acc4">
				        	<Label id="CTVTxnLabel5" styleclass="Label_Components">
						    	<fmt:message key="BlueCash.DepositorMobile"/>
					    	</Label>
					     	<Label id="CTVTxnLabel6" styleclass="Label_Components_One">
						    	<mba:out value="${COUNTRY_CODE}"/>
					    	</Label>
					    	<Input id="CUST_MSISDN" value="<mbaParams:value key="CUST_MSISDN"/>" styleclass="Migration_V17" maxlength="8" type="number" />  
						</Panel>				
					
						<Panel layout="horizontal" sepspacing="10" styleclass="Migration_Acc4">
				        	<Label fontstyle="normal" id="CTVTxnLabel7" styleclass="Label_Components">
						    	<fmt:message key="BlueCash.BeneficiaryMobile"/>
					    	</Label>
					    	<Label id="CTVTxnLabel8" styleclass="Label_Components_One">
						    	<mba:out value="${COUNTRY_CODE}"/>
					    	</Label>
					    	<Input id="BeneficiaryMobileNo" value="<mbaParams:value key="BeneficiaryMobileNo"/>" styleclass="Migration_V17" maxlength="8" type="number" /> 
						</Panel>
					
						<Panel layout="horizontal"  styleclass="Migration_Acc4">
				        	<Label id="CTVTxnLabel9" styleclass="Label_Components">
						    	<fmt:message key="BlueCash.VoucherAmt"/>
					    	</Label>
					    	<Label id="CTVTxnLabel11" styleclass="Label_Components_One">
						    	<mba:out value="${sessionScope.loginVO.currencyCode}"/>
					    	</Label>
					    	<Input id="Amount" value="<mbaParams:value key="Amount"/>" styleclass="Migration_V17" maxlength="17" type="number" /> 
						
							<Input type="text" id="AmountCC" value="${sessionScope.loginVO.currencyCode}" hidden="1"/>
						
						</Panel>
						
					</Panel>
			</Panel>
			
			<Panel halign="center" sepspacing="15" styleclass="Migration_V3">
				
				<Panel styleclass="Migration_Acc20">
					<mba:set var="selected"><mbaParams:value key="IDProof"/></mba:set>
  						<mba:set var="chk" value="0"></mba:set> 
  						<mba:if test="${selected eq '1'}">
  						<mba:set var="chk" value="1"></mba:set>
   						</mba:if>
					<Input id="IDProof" type="checkbox" styleclass="Migration_Acc21" checked="${chk}" imageon="red1.png" imageoff="icon1.png" value="YES"/>
					
					<Label  styleclass="Migration_V4" id="CTVTxnLabel12">
						<fmt:message key="BlueCash.IDProof"/>
					</Label>
				</Panel>
				
				<Panel id="Charge" styleclass="Migration_V7">
					<mba:set var="selected"><mbaParams:value key="Charges"/></mba:set>
  						<mba:set var="chk" value="0"></mba:set> 
  						<mba:if test="${selected eq '1'}">
  						<mba:set var="chk" value="1"></mba:set>
   						</mba:if>
					<Input id="Charges" type="checkbox" checked="${chk}" styleclass="Migration_Acc21" imageon="red1.png" imageoff="icon1.png" value="YES"/>
					
					<Label  styleclass="Migration_V4" id="CTVTxnLabel13">
						<fmt:message key="BlueCash.Charges"/>
					</Label>
				</Panel>
			
			</Panel>
					
			<Panel id="CTVTxnPanel5" styleclass="Migration_V18" sepspacing="12">
               <Button value="Continue" id="ContinueButton" styleclass="Migration_V19"  type="submit">
                     <fmt:message key="Button.Continue"/>
                  </Button>
                  <Button value="Cancel" id="CancelButton" styleclass="Migration_Acc2"  type="submit">
                     <fmt:message key="Button.Cancel"/>
                  </Button>
            </Panel>
		</Panel>
	</Panel>
	<mbaParams:mbparam/>
	<mbaParams:sessionKey/>		
</Viewcontainer>
