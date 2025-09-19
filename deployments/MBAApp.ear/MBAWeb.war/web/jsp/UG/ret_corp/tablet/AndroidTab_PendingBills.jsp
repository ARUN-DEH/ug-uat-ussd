<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_PendingBills" layout="vertical" bgimagesrc="fb_login_bg.png">

       <Panel id="AcOpDet_PNL_mastercanvas"  layout="vertical" styleclass="Page_PNL_mastercanvas" sepspacing="0" >
              <%@ include file="AndroidTab_Header.jsp" %>


		<Panel id="AcOpDet_PNL_Body" styleclass="MainLower_PNL" layout="horizontal" sepspacing="0" >
                  
           
             <!-- Quick Links -->
            <%@ include file="AndroidTab_QuickLinks.jsp" %>  

			<!-- Submenus -->
			
			 <Panel id="Payment_PNL_SubMenus" bgimagesrc="middlepane_bg.png" layout="vertical" styleclass="ACop_PNL_submenuMain" sepspacing="0" >
			                         <Panel  id="Payment__PNL_RegisteredBiller"   styleclass="ACop_PNL_submenuSP_Main"   >
                                  
                                  <Button id="Payment_PNL_Biller_submenu" name="Payment_PNL_Biller_submenu" type="button" styleclass="ACop_PNL_submenuBTN" value="details" anchor="AndroidTab_PaymentIMPSBenificiary" ></Button>
                                 <Image imagesrc="unselected.png" umeenabled="false" styleclass="SubImgStyle"/> 
                                  <Label  id="Payment_LBL_submenuTitle" styleclass="ACop_LBL_submenuTitle" ><mba:message key="PaymentSingle.HeaderLabel.Biller"/></Label>
                                 
                                 
                           </Panel>
                           <Image imagesrc="blue_seperator.png" umeenabled="false" styleclass="SubLineImgStyle" />   
                          
                                  
                               
									<mba:forEach items="${BILLER_LIST_DETAILS}" var="biller" varStatus="position">
									
										<Panel  id="AcOpDetail__PNL_operative"   styleclass="ACop_PNL_submenuSP" >
										
										<mba:choose>
										<mba:when test="${position.index eq '0'}">
										<Button id="ProceedButton1" name="ProceedButton1" type="button" value="Login"
											anchor="AndroidTab_PaymentBiller&amp;CREDIT_ACCOUNT=<mba:out value="${position.index}"/>&amp;CLICKED=PMT"  styleclass="ACop_PNL_submenuBTN11">
											<mba:out value="${biller.billerName}"/>-<mba:out value="${biller.billerNickName}" />
										</Button>
										</mba:when>
										<mba:otherwise>
										<Button id="ProceedButton1" name="ProceedButton1" type="button" value="Login"
											anchor="AndroidTab_PaymentBiller&amp;CREDIT_ACCOUNT=<mba:out value="${position.index}"/>&amp;CLICKED=PMT"  styleclass="ACop_PNL_submenuBTN">
											<mba:out value="${biller.billerName}"/>-<mba:out value="${biller.billerNickName}" />
										</Button>
										</mba:otherwise>
										</mba:choose>
									
									<Line   styleclass="ACop_LINE_line"    linecolor="#cccccc" top="97%" />
										</Panel>
								</mba:forEach>
						
                           
                           
                         
                            <Panel  id="AcOpDetail__PNL_operative"   styleclass="ACop_PNL_submenuSP_Main"   >
                                  
                                  <Button id="Payment_PNL_Biller_submenu_4" name="Payment_PNL_Biller_submenu_4" type="button" styleclass="ACop_PNL_submenuBTN" value="details" anchor="AndroidTab_PaymentAdhocDetail" ></Button>
                                 <Image imagesrc="unselected.png" umeenabled="false" styleclass="SubImgStyle"/> 
                                  <Label id="Payment_LBL_submenuTitle"  styleclass="ACop_LBL_submenuTitle" ><mba:message key="PaymentSingle.HeaderLabel.Adhoc"/></Label>
                                 
                                   <Line        styleclass="SubLineStyle" />
                           </Panel>
                              <Image imagesrc="blue_seperator.png" umeenabled="false" styleclass="SubLineImgStyle" />   
                           
                                <mba:forEach items="${BILLER_DETAILS}" var="billers" varStatus="position">
									
										<Panel  id="AcOpDetail__PNL_operative"   styleclass="ACop_PNL_submenuSP" >
										
										
										<Button id="ProceedButton1" name="ProceedButton1" type="button" value="Login"
											anchor="AndroidTab_AdhocPayments&amp;ADHOC_BILLER=<mba:out value="${billers.key}"/>&amp;CREDIT_ACCOUNT=<mba:out value="${position.index}"/>&amp;CLICKED=PMT"  styleclass="ACop_PNL_submenuBTN">
											<mba:out value="${billers.key}"/>
										</Button>
										
									
									<Line   styleclass="ACop_LINE_line"    linecolor="#cccccc" top="97%" />
										</Panel>
								</mba:forEach>  
                           
                                  
                               
									
                         <Image imagesrc="blue_seperator.png" umeenabled="false" styleclass="SubLineImgStyle" />
                     </Panel>

			<!-- Right Panel Top -->
			<Panel id="Payment_PNL_DetailContainer" styleclass="DetailCont_Style" layout="vertical" sepspacing="0">

				<!-- Button Panel -->

				<Panel id="Payment_Single_Panel" styleclass="ButtonPaneL_Style"  >
					<!-- Panel for tabs -->
			
					
					<Button id="Payment_BTN_SinglePayment" name="Payment_BTN_SinglePayment" anchor="AndroidTab_PaymentSingleUrl&amp;TabValue=PAYONE" styleclass="ButtonPaneLBTN_Style1" type="button">
						<mba:message key="PaymentSingle.SingleLabel"/>
					</Button>

					
					
					<Button id="Payment_BTN_Recurring" name="Payment_BTN_Recurring" styleclass="ButtonPaneLBTN_Style2" type="button"
						anchor="AndroidTab_PaymentRecurring&amp;TabValue=PAYREC"><mba:message key="PaymentSingle.RecLabel"/></Button>

					
					
					<Button id="Payment_BTN_Pending" name="Payment_BTN_Pending" styleclass="ButtonPaneLBTN_Style31" type="button"
						anchor="AndroidTab_PaymentPendingBills&amp;TabValue=PENDBILL&amp;menuId=PRTBPY"><mba:message key="PaymentSingle.PendingLabel"/></Button>
					
					
					
					
					<Button id="Payment_BTN_Rejected" name="Payment_BTN_Rejected"  styleclass="ButtonPaneLBTN_Style4" type="button"
						anchor="AndroidTab_PaymentRejectedBills&amp;TabValue=REJBILL&amp;menuId=PRTBPY"><mba:message key="PaymentSingle.RejectedLabel"/></Button>
					
					
					<Button id="Payment_BTN_View"  name="Payment_BTN_View" styleclass="ButtonPaneLBTN_Style5" type="button"
						anchor="AndroidTab_PaymentView"><mba:message key="PaymentSingle.ViewLabel"/></Button>

					
						
					<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false"
						styleclass="ButtonPaneLBTNSep_Style"/>
				</Panel>

				

				<!-- Right Bottom -->
	
	<Panel id="AcTransfer_PNL_Workflow" styleclass="AcOpMini_PNLsty_Workflow" layout="vertical" sepspacing="0" vscrollable="true" >
		
		<Panel styleclass="HelpImg_PNL_generic" >
				<mba:Help/>
		</Panel>
		
			<mba:set var="status" value="WTA"></mba:set>
			<mba:set var="noOfBills" value="0"></mba:set>
			
		<mba:forEach items="${PENDREJBILLS}" var="bill" varStatus="loop">
			
			<mba:choose>
				<mba:when test="${bill.status eq status}">
				<mba:set var="noOfBills" value="${noOfBills+1}"></mba:set>
		
				<Panel  id="BLAdd_PNL_1"   styleclass="BL_PNL_AddButtonImageOuter1" >
			   
			   		<Panel styleclass="BL_PNL_AddButtonImageInner1"  >
                                  
	                     <Button  id="BLAdd_BTN_1" type="button" value="BLAdd_BTN_1" anchor="AndroidTab_PendingBillDetailsUrlRq&amp;BillId=<mba:out value="${bill.billId}"/>" styleclass="ACop_PNL_submenuBTN" ></Button>
	                     <Image  imagesrc="disclosure.png" umeenabled="false" styleclass="BL_ImG_AddBillerImage" />
	                     <Label  id="BLAdd_LBL_top1" styleclass="BL_LBL1" ><mba:out value="${bill.beneficiaryName}"/></Label>
	                     <Label  id="BLAdd_LBL_bottom1" styleclass="BL_LBL2" ><mba:out value="${bill.amount}"/></Label>
	                      <Label  id="BLAdd_LBL_bottom1" styleclass="BL_LBL3" ><mba:message key="BillDet.DueDateLabel"/>:<mba:out value="${bill.dueDate}"/></Label>
                  
                    </Panel>  
                     
                </Panel>				
		</mba:when>
		</mba:choose>
		</mba:forEach>
		
		
		<mba:choose>
				<mba:when test="${noOfBills eq 0}">
						<Label id="successMsg"  styleclass="TransfersSuccess_Label"   >
							<mba:message key="Nopendingbills.errmsg"/>
						</Label>
				</mba:when>
		</mba:choose>
		
		<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
		<mba:mbparam/>
		
	</Panel>
				
				
			</Panel>
			
	</Panel>

</Panel>


<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam />
</Viewcontainer>
