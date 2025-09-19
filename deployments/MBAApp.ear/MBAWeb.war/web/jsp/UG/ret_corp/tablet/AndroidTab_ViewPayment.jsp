<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_ViewPayment" layout="vertical" bgimagesrc="fb_login_bg.png">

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

					
					
					<Button id="Payment_BTN_Pending" name="Payment_BTN_Pending" styleclass="ButtonPaneLBTN_Style3" type="button"
						anchor="AndroidTab_PaymentPendingBills&amp;TabValue=PENDBILL&amp;menuId=PRTBPY"><mba:message key="PaymentSingle.PendingLabel"/></Button>
					
					
					
					
					<Button id="Payment_BTN_Rejected" name="Payment_BTN_Rejected"  styleclass="ButtonPaneLBTN_Style4" type="button"
						anchor="AndroidTab_PaymentRejectedBills&amp;TabValue=REJBILL&amp;menuId=PRTBPY"><mba:message key="PaymentSingle.RejectedLabel"/></Button>
					
					
					<Button id="Payment_BTN_View"  name="Payment_BTN_View" styleclass="ButtonPaneLBTN_Style51" type="button"
						anchor="AndroidTab_PaymentView&amp;TabValue=VIEW&amp;menuId=VSRPMT"><mba:message key="PaymentSingle.ViewLabel"/></Button>

					
						
					<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false"
						styleclass="ButtonPaneLBTNSep_Style"/>
				</Panel>


				<!-- Right Panel bottom -->
<Panel id="AcTransfer_PNL_Workflow" layout="vertical" vscrollable="true"
		styleclass="RightMainPaneL_Style">

		<Panel id="help" styleclass="Transfers_Panel_Components_Help">
			<mba:Help/>
		</Panel>

		<Panel id="from" styleclass="Transfers_Panel_Components">

			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="ViewPmt.FromLabel" />
			</Label>


			<Select id="DEBIT_ACCOUNT" name="DEBIT_ACCOUNT" viewmode="picker" styleclass="Transfers_Dropdown_TransferBig">
				<mba:forEach items="${ACCOUNTS}" var="accounts" varStatus="position">
					<Option value="<mba:out value="${position.index}" />"
						<mba:if test="${position.index==0}">
							selected="1"
								</mba:if>
						>
						<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID" />
					</Option>
				</mba:forEach>
			</Select>


		</Panel>

		<Panel id="to" styleclass="Transfers_Panel_Components">

			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="ViewPmt.ToLabel" />
			</Label>
			<Label styleclass="ACop_LBL_accDetRightTransfer" left="35%">
				<mba:out value="${BILLER_LIST_DETAILS[CREDIT_ACCOUNT].billerNickName}" />
			</Label>

		</Panel>




		<Panel id="date" styleclass="Transfers_Panel_Components"
			sepspacing="0">
			<Label styleclass="ACop_LBL_accDetleft">
				<mba:message key="ViewPmt.Datelabel" />
						</Label>
			<Panel id="DateSmall" layout="horizontal"
				styleclass="Transfers_Panel_Components_Radio_View">
				<Date id="TXN_DATE_FROM" name="TXN_DATE_FROM" format="<mba:message key="MBTab_DateFormat"/>" 
					styleclass="Transfer_date_right_transfer">
					</Date>
				<Date id="TXN_DATE_TO" name="TXN_DATE_TO" format="<mba:message key="MBTab_DateFormat"/>" 
					styleclass="Transfer_date_right_View">
					</Date>
			</Panel>
		</Panel>

		<Panel id="Details" styleclass="Transfers_Panel_Components_Radio_Details">
				<Label styleclass="ACop_LBL_accDetleftDet">
				<mba:message key="PmtView.Details"/>
				</Label>
				
				<Panel id="holidayOptions"  layout="vertical"  sepspacing="0" left="34%" styleclass="Panel_Components_Radio_Small" >
					<Panel id="holidaysOne"  layout="horizontal" sepspacing="24dp" styleclass="Transfers_Panel_Components_Radio_In">
			
						<Input type="radio" id="ViewType" name="ViewType"
						 styleclass="Transfer_radio_right_date"  value="S" checked="1" 	/>
						<Label styleclass="ACop_LBL_accDetleft"  >
							<mba:message key="PmtView.radio.single"/>
						</Label>
						
					</Panel>
					
					<Panel id="holidaysOne"  layout="horizontal" sepspacing="24dp" styleclass="Transfers_Panel_Components_Radio_In">
			
						<Input type="radio" id="ViewType" name="ViewType"
						 styleclass="Transfer_radio_right_date"  value="R"/>
						<Label styleclass="ACop_LBL_accDetleft"  >
							<mba:message key="PmtView.radio.recurring"/>
						</Label>
						
					</Panel>
					
					<Panel id="holidaysOne"  layout="horizontal" sepspacing="24dp" styleclass="Transfers_Panel_Components_Radio_In">
			
						<Input type="radio" id="ViewType" name="ViewType"
						 styleclass="Transfer_radio_right_date"  value="I" 	/>
						<Label styleclass="ACop_LBL_accDetleft"  >
							<mba:message key="PmtView.radio.incomplt"/>
						</Label>
						
					</Panel>
					
					<Panel id="holidaysOne"  layout="horizontal" sepspacing="24dp" styleclass="Transfers_Panel_Components_Radio_In">
			
						<Input type="radio" id="ViewType" name="ViewType"
						 styleclass="Transfer_radio_right_date"  value="C"	/>
						<Label styleclass="ACop_LBL_accDetleft"  >
							<mba:message key="PmtView.radio.complt"/>
						</Label>
						
					</Panel>
				</Panel>

		</Panel>
		
		<Panel id="line" styleclass="Transfers_Panel_Components">
						<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false"
							styleclass="ButtonPaneLBTNSepMid_Style" />

			</Panel>

		<Panel id="buttons" styleclass="Transfers_Panel_Components"
			sepspacing="0" layout="horizontal">
			<Button id="ResetView" name="ResetView" bgimagesrc="secondary_action_grey.png" type="button" value="Login"
				anchor="AndroidTab_ViewPmtUrlRq" styleclass="Button_rightGrey_TransferMain">
				<mba:message key="ViewPmt.Button.Reset" />
			</Button>
			<Button id="ButtonGo" name="ButtonGo" type="submit"
				value="Login" bgimagesrc="primary_action_blue.png" styleclass="Button_rightGrey_TransferMainRight">
				<mba:message key="ViewPmt.Button.Go" />
			</Button>
		</Panel>



	</Panel>
				
				
			</Panel>
			
	</Panel>

</Panel>


<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam />
</Viewcontainer>
