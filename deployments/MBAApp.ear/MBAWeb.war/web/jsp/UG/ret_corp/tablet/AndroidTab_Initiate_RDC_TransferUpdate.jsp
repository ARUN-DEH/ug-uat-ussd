<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_Initiate_RDC_TransferUpdate" layout="vertical" bgimagesrc="fb_login_bg.png" sepspacing="0" pagetype="update">



<!-- Right Panel bottom -->
		<Panel id="AcTransfer_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style">
				
				

					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
						<mba:Help/>
				</Panel>
				
					<mba:choose>
	<mba:when test="${empty(ERROR_MESSAGE)}">

					<Panel id="from" styleclass="Transfers_Panel_Components">

						<Label styleclass="ACop_LBL_accDetleft"><mba:message key="RDC.Deposit" /></Label>






						<Label  id="CREDIT_ACCOUNT" name="CREDIT_ACCOUNT" styleclass="ACop_LBL_accDetRightTransfer" left="35%">
							<mba:out value="${ValueObject1[CREDIT_ACCOUNT].accountNumber}"/>-<mba:out value="${ValueObject1[CREDIT_ACCOUNT].accountNickName}" />
						
					
						</Label>


					</Panel>

					<Panel id="to" styleclass="Transfers_Panel_Components">

						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="RDC.Amount" />
						</Label>
						
						<Input id="ENTRY_AMT" name="ENTRY_AMT" type="number"  placeholder="0.0" styleclass="BP_Text_right_TransferSmall" />
						
						
					<!-- 	<Label styleclass="Payment_right_Lable" >				
							USD
						</Label> -->

					</Panel>

									

                    <Panel id="currency" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="PaymentSingle.CurrLabel"/>
						</Label>

						<Select id="TXN_CRN" name="TXN_CRN" viewmode="picker" styleclass="Transfers_Dropdown_TransferSmall">
							 <mba:forEach items="${CRN}" var="cocd" >                
				                <Option value="<mba:out value="${cocd.code}"/>"
				            
				    	        
				    	        <mba:if test="${cocd.code == PRPM_DATA['HOME_CUR_CODE']}">
										selected="1"
									</mba:if>
									>	
				    	        <mba:out value="${cocd.code}"/>
				    	        </Option>
				        	</mba:forEach>   
						</Select>

					</Panel>


					
					



	<Panel id="to" styleclass="Transfers_Panel_Components">

						<Label styleclass="ACop_LBL_accDetleft" >
						<mba:message key="RDC.CaptureCheckImages" />
						</Label>
						
					
					</Panel>
					
				
					
<Panel id="buttons" styleclass="Transfers_Panel_Components"
						sepspacing="0" layout="horizontal" >
						<Button id="TransferRq1" name="TransferRq1" type="button" bgimagesrc="secondary_action_grey.png" value="Login"
							styleclass="Button_rightGrey_TransferMain">
							<mba:message key="RDC.FrontofChequeImg" />
						</Button>
						<Button id="TransferRq2" name="TransferRq2" type="button" value="Login" bgimagesrc="primary_action_blue.png"
							 styleclass="Button_rightGrey_TransferMainRight">
							<mba:message key="RDC.BackofChequeImg" />
						</Button>
					</Panel>
					
					
					
			<Panel id="buttons" styleclass="RDC_ImagePanel" 
						sepspacing="0" layout="horizontal" >
						 <Image id="Front_Image" umeenabled="false" styleclass="RDC_frontImage"/>
						 <Image id="Back_Image" umeenabled="false" styleclass="RDC_BackImage"/>
					</Panel>
							
					
					
					
					
					<Panel id="buttons" styleclass="Transfers_Panel_Components"
						sepspacing="0" layout="horizontal" >
						<Button id="reset" name="reset" type="button" bgimagesrc="secondary_action_grey.png" value="Login"
							anchor="AndroidTab_Dashboard" 
							styleclass="Button_rightGrey_TransferMain">
								<mba:message key="RDC.CancelBtn" />
						</Button>
						<Button id="BtnContinue" name="BtnContinue" type="submit" value="Login" bgimagesrc="primary_action_blue.png"
							
							 styleclass="Button_rightGrey_TransferMainRight">
							<mba:message key="RDC.ContinueBtn" />
						</Button>
					</Panel>
					</mba:when>
				<mba:otherwise>
		
		
		                       <Panel styleclass="Transfers_Panel_Components" layout="horizontal" >
								  <Label id="title" name="title" styleclass="ACop_LBL_VasTitle"  >${ERROR_MESSAGE}</Label>
								</Panel>
		
				
				</mba:otherwise>
				</mba:choose>
					
				</Panel>
		











 <Input type="text" id="CLICKED" name="CLICKED" value="RDC" hidden="1" /> 
	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	<mba:mbparam/>

</Viewcontainer>