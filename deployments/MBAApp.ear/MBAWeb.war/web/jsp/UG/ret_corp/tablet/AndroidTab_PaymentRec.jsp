<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_PaymentRec" layout="vertical" bgimagesrc="fb_login_bg.png">

       <Panel id="AcOpDet_PNL_mastercanvas"  layout="vertical" styleclass="Page_PNL_mastercanvas" sepspacing="0" >
              <%@ include file="AndroidTab_Header.jsp" %>


		<Panel id="AcOpDet_PNL_Body" styleclass="MainLower_PNL" layout="horizontal" sepspacing="0" >
                  
           
             <!-- Quick Links -->
            <%@ include file="AndroidTab_QuickLinks.jsp" %>  

			<!-- Submenus -->
			
			 <Panel id="Payment_PNL_SubMenus" bgimagesrc="middlepane_bg.png" layout="vertical" styleclass="ACop_PNL_submenuMain" sepspacing="0" vscrollable="true">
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

					
					
					<Button id="Payment_BTN_Recurring" name="Payment_BTN_Recurring" styleclass="ButtonPaneLBTN_Style21" type="button"
						anchor="AndroidTab_PaymentRecurring&amp;TabValue=PAYREC"><mba:message key="PaymentSingle.RecLabel"/></Button>

					
					
					<Button id="Payment_BTN_Pending" name="Payment_BTN_Pending" styleclass="ButtonPaneLBTN_Style3" type="button"
						anchor="AndroidTab_PaymentPendingBills&amp;TabValue=PENDBILL&amp;menuId=PRTBPY"><mba:message key="PaymentSingle.PendingLabel"/></Button>
					
					
					
					
					<Button id="Payment_BTN_Rejected" name="Payment_BTN_Rejected"  styleclass="ButtonPaneLBTN_Style4" type="button"
						anchor="AndroidTab_PaymentRejectedBills&amp;TabValue=REJBILL&amp;menuId=PRTBPY"><mba:message key="PaymentSingle.RejectedLabel"/></Button>
					
					
					<Button id="Payment_BTN_View"  name="Payment_BTN_View" styleclass="ButtonPaneLBTN_Style5" type="button"
						anchor="AndroidTab_PaymentView&amp;TabValue=VIEW&amp;menuId=VSRPMT"><mba:message key="PaymentSingle.ViewLabel"/></Button>

					
						
					<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false"
						styleclass="ButtonPaneLBTNSep_Style"/>
				</Panel>


				 <!-- Right Panel bottom -->
				<Panel id="AcTransfer_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style">

					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
						<mba:Help/>
					</Panel>

					<Panel id="from" styleclass="Transfers_Panel_Components">

						<Label styleclass="ACop_LBL_accDetleft"><mba:message key="PaymentRecurring.FromLabel"/></Label>


						<Select id="DEBIT_ACCOUNT" name="DEBIT_ACCOUNT" viewmode="picker" styleclass="Transfers_Dropdown_TransferBig">
							<mba:forEach items="${ACCOUNTS}" var="accounts" varStatus="position">                		
	                		<Option value="<mba:out value="${position.index}"/>"
	                			<mba:if test="${position.index==0}">
									selected="1"
								</mba:if>	
	    	            	><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></Option>
	        	    		</mba:forEach>  
						</Select>


					</Panel>

					<Panel id="to" styleclass="Transfers_Panel_Components">

						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="PaymentRecurring.ToLabel"/>
						</Label> 
						<Label styleclass="ACop_LBL_accDetRightTransfer" left="35%">
							<mba:out value="${BILLER_LIST_DETAILS[CREDIT_ACCOUNT].billerNickName}"/>
						</Label>

					</Panel>

					<Panel id="amount" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="PaymentRecurring.AmtLabel"/>
						</Label>

						<Input id="ENTRY_AMT" name="ENTRY_AMT" type="number" size="16" placeholder="0.00" styleclass="BP_Text_right_TransferSmall" />

					</Panel>

					<Panel id="currency" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="PaymentRecurring.CurrLabel"/>
						</Label>

						<Select id="TXN_CRN" name="TXN_CRN" viewmode="picker" styleclass="Transfers_Dropdown_TransferSmall">
							 <mba:forEach items="${TxnCurr}" var="cocd" >                
				                <Option value="<mba:out value="${cocd.code}"/>"
				                	<mba:if test="${cocd.defaultValue==true}">
										selected="1"
									</mba:if>	
				    	        ><mba:out value="${cocd.code}"/></Option>
				        	</mba:forEach>   
						</Select>

					</Panel>

			<Panel id="freq" styleclass="Transfers_Panel_Components">	
				<Label styleclass="ACop_LBL_accDetleft">
					<mba:message key="PaymentRecurring.FreqLabel"/>
				</Label>
			
			<Select id="REC_FREQ" name="REC_FREQ" viewmode="picker" styleclass="Transfers_Dropdown_TransferSmall">
				<mba:forEach items="${ValueObject5}" var="cocd">                		
	                		<Option value="<mba:out value="${cocd.code}" />"
	    	            	><mba:out value="${cocd.description}" /></Option>
	        	</mba:forEach>  
			</Select>
			</Panel>
			
				<Panel id="days" styleclass="Transfers_Panel_Components">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="PaymentRecurring.DaysLabel"/>
			</Label>
			
			<Input id="REC_NDAYS" name="REC_NDAYS" type="number" placeholder="Enter if the Frequency is Every 'N' Days" size="5"  styleclass="BP_Text_right_TransferSmall" />
			</Panel>
			
			
		<Panel id="date" styleclass="Transfers_Panel_Components">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="PaymentRecurring.DateLabel"/>
			</Label>
			 
			<Date id="TXN_DATE" name="TXN_DATE" format="<mba:message key="MBTab_DateFormat"/>" styleclass="BP_date_right_transfer">	
			${fn:parseCurrentDateWithFormat(cm, MBTAB_DATE_FORMAT) }			
			</Date>
		</Panel>
				
			<Panel id="holidays"   styleclass="Transfers_Panel_Components_Radio">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="PaymentRecurring.HolidaysLabel"/>
			</Label>
			
			<Panel id="holidayOptions"  layout="vertical"  sepspacing="0" left="15%" styleclass="Transfers_Panel_Components_Radio_Small" >
			
			<mba:set var="firstIndex" value="0"></mba:set>
			
			<mba:forEach items="${ValueObject4}" var="cocd" varStatus="position" >
			<Panel id="holidaysOne"  layout="horizontal" sepspacing="24dp" styleclass="Transfers_Panel_Components_Radio_In">
			
				<Input type="radio" id="HOL_CRIT" name="HOL_CRIT"
				 styleclass="Transfer_radio_right_date"  value="<mba:out value="${cocd.code}"/>"
					<mba:choose>
						<mba:when test="${position.index eq firstIndex}">
							checked="1" 							
						</mba:when>									
					</mba:choose>	
					/>
				<Label styleclass="ACop_LBL_accDetleft"  >
					<mba:out value="${cocd.description}"/>
				</Label>
				
				</Panel>
				</mba:forEach>
			</Panel>
			</Panel>
			
			
       		<Panel id="installmemt" styleclass="Transfers_Panel_Components">				
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="PaymentRecurring.InstLabel"/>
			</Label>
			
			<Input id="REC_INSTLMNT" name="REC_INSTLMNT" type="number" styleclass="BP_Text_right_TransferSmall" />
			</Panel>			
			
				
					<Panel id="remarks" styleclass="Transfers_Panel_Components">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="PaymentRecurring.RemarksLabel"/>
			</Label>
			
			<Input id="REMARKS" name="REMARKS" type="text" styleclass="BP_Text_right_Transfer"/>
			</Panel>
	    
	     	<Panel id="line" styleclass="Transfers_Panel_Components">
						<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false"
							styleclass="ButtonPaneLBTNSepMid_Style" />

			</Panel>


					<Panel id="buttons" styleclass="Transfers_Panel_Components"
						sepspacing="0" layout="horizontal" >
						<Button id="Reset" name="Reset" type="button"  value="Login" bgimagesrc="secondary_action_grey.png"
							anchor="AndroidTab_PaymentRecUrlRq" 
							styleclass="Button_rightGrey_TransferMain">
							<mba:message key="PaymentRecurring.Button.Reset"/>
						</Button>
						<Button id="RecurringPmtRq" name="RecurringPmtRq" type="submit" value="Login" 
							bgimagesrc="primary_action_blue.png"							
							 styleclass="Button_rightGrey_TransferMainRight">
							<mba:message key="PaymentRecurring.Button.Continue"/>
						</Button>
					</Panel>
					
					<Input type="text" id="UserType" name="UserType" value="<mba:out name="USER_TYPE" object="cache" scope="session"/>" hidden="1" />
				<Input type="text" id="MB_TXN_TYPE" name="MB_TXN_TYPE" value="SCHRPAY" hidden="1" />
			
				</Panel>
				
				
			</Panel>
			
	</Panel>

</Panel>
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam />
</Viewcontainer>