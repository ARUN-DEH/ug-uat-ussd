<%@ include file="CommonInclude.jsp" %>

<Viewcontainer id="AndroidTab_TransfersView" layout="vertical" bgimagesrc="fb_login_bg.png">


       <Panel id="AcOpDet_PNL_mastercanvas"  layout="vertical" styleclass="Page_PNL_mastercanvas" sepspacing="0" >

              <%@ include file="AndroidTab_Header.jsp" %>

		<Panel id="AcOpDet_PNL_Body" styleclass="MainLower_PNL" layout="horizontal" sepspacing="0" >

            <!-- Quick Links -->

            <%@ include file="AndroidTab_QuickLinks.jsp" %>  

			    <Panel id="AcOpdet_PNL_SubMenus" bgimagesrc="middlepane_bg.png" layout="vertical" styleclass="ACop_PNL_submenuMain" sepspacing="0" vscrollable="true">

                             <!-- <Image imagesrc="middlepane_bg.png" umeenabled="false" width="100%" height="100%" />  -->

                          <Panel  id="AcOpDetail__PNL_operative"   styleclass="ACop_PNL_submenuSP_Main"   >

                                  <Button id="AcOpDetail_BTN_2" name="AcOpDetail_BTN_2" type="button" styleclass="ACop_PNL_submenuBTN" value="details" anchor="AndroidTab_TransfersAdhocDetail" > </Button>

                                 <Image imagesrc="unselected.png" umeenabled="false" width="100%" height="100%" left="0%" top="0%"/> 

                                  <Label  styleclass="ACop_LBL_submenuTitle" ><mba:message key="TransferSingle.HeaderLabel.Account"/></Label>

                           </Panel>

                           <Image imagesrc="blue_seperator.png" umeenabled="false" width="100%" valign="bottom" />
                           
                           

                            <mba:forEach items="${XFRACCOUNTS}" var="accounts" varStatus="position">

                           			<Panel  id="AcOpDetail__PNL_operative"   styleclass="ACop_PNL_submenuSP" >
                           			
                           			<mba:choose>
                           		<mba:when test="${DUMMY_TXN_TYPE eq 'XFR_TRANSFER'}">
										<mba:choose>

										<mba:when test="${position.index eq '0'}">

				            		 	<Button id="ProceedButton1" name="ProceedButton1" type="button" value="Login"

												anchor="AndroidTab_TransfersSingleSelf&amp;TXN_TYPE=XFR&amp;CREDIT_ACCOUNT=<mba:out value="${position.index}"/>" styleclass="ACop_PNL_submenuBTN11">

											<mba:out value="${accounts.accountNickName}"/>-<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>-Self

										</Button>
										
										</mba:when>

				            			<mba:otherwise>
				            			
				            			<Button id="ProceedButton1" name="ProceedButton1" type="button" value="Login"

												anchor="AndroidTab_TransfersSingleSelf&amp;TXN_TYPE=XFR&amp;CREDIT_ACCOUNT=<mba:out value="${position.index}"/>" styleclass="ACop_PNL_submenuBTN">

											<mba:out value="${accounts.accountNickName}"/>-<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>-Self

										</Button>
										
												
								</mba:otherwise>

				           	 </mba:choose>
				           	 </mba:when>
				           	 <mba:otherwise>
				           	 		<Button id="ProceedButton1" name="ProceedButton1" type="button" value="Login"

												anchor="AndroidTab_TransfersSingleSelf&amp;TXN_TYPE=XFR&amp;CREDIT_ACCOUNT=<mba:out value="${position.index}"/>" styleclass="ACop_PNL_submenuBTN">

											<mba:out value="${accounts.accountNickName}"/>-<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>-Self

										</Button>
				           	 </mba:otherwise>
				           	 </mba:choose>
										<Line   styleclass="ACop_LINE_line"    linecolor="#cccccc" top="97%" />

									</Panel>

							</mba:forEach>

											

						
						
						<mba:if test="${not empty(benefVoList)}">

									<mba:forEach items="${benefVoList}" var="benf" varStatus="position">

										<Panel  id="AcOpDetail__PNL_operative"   styleclass="ACop_PNL_submenuSP" >
										
										<mba:choose>
                           		<mba:when test="${DUMMY_TXN_TYPE eq 'PMT_TRANSFER'}">
										<mba:choose>

										<mba:when test="${position.index eq '0'}">

										<Button id="ProceedButton1" name="ProceedButton1" type="button" value="Login"

											anchor="AndroidTab_TransfersSingleBenf&amp;TXN_TYPE=PMT&amp;CREDIT_ACCOUNT=<mba:out value="${position.index}"/>&amp;menuId=TPFT"  styleclass="ACop_PNL_submenuBTN11">

											<mba:out value="${benf.beneficiaryNickName}"/>-<mba:out value="${benf.beneficiaryAccountNumber}" entity="ACCOUNTID"/>-Beneficiary

										</Button>
										
										</mba:when>

				            			<mba:otherwise>
											
											<Button id="ProceedButton1" name="ProceedButton1" type="button" value="Login"

											anchor="AndroidTab_TransfersSingleBenf&amp;TXN_TYPE=PMT&amp;CREDIT_ACCOUNT=<mba:out value="${position.index}"/>&amp;menuId=TPFT"  styleclass="ACop_PNL_submenuBTN">

											<mba:out value="${benf.beneficiaryNickName}"/>-<mba:out value="${benf.beneficiaryAccountNumber}" entity="ACCOUNTID"/>-Beneficiary
											
										</Button>
										
								</mba:otherwise>

				           	 </mba:choose>
				           	 </mba:when>
				           	 <mba:otherwise>
				           	 	<Button id="ProceedButton1" name="ProceedButton1" type="button" value="Login"

											anchor="AndroidTab_TransfersSingleBenf&amp;TXN_TYPE=PMT&amp;CREDIT_ACCOUNT=<mba:out value="${position.index}"/>&amp;menuId=TPFT"  styleclass="ACop_PNL_submenuBTN">

											<mba:out value="${benf.beneficiaryNickName}"/>-<mba:out value="${benf.beneficiaryAccountNumber}" entity="ACCOUNTID"/>-Beneficiary
											
										</Button>
				           	 </mba:otherwise>
				           	 </mba:choose>

									
									<Line   styleclass="ACop_LINE_line"    linecolor="#cccccc" top="97%" />

										</Panel>

								</mba:forEach>

						</mba:if>
						
						<mba:if test="${not empty(ValueObject4)}">				           
				          <mba:forEach items="${CC_ACCOUNTS}" var="ccSummary" varStatus="position">				          
                           <Panel id="AcOpDetail__PNL_cc"  styleclass="ACop_PNL_submenuSP"  >  
				            		 	<Button id="ProceedButton1" name="ProceedButton1" type="button" value="Login"  anchor="AndroidTab_TransfersCC&amp;CREDIT_ACCOUNT=<mba:out value="${position.index}"/>&amp;menuId=CCPY&amp;CLICKED=TXN"  styleclass="ACop_PNL_submenuBTN">

											Credit Card-<mba:out value="${ccSummary.cardNo}" entity="CREDITCARDNO"/>
											
										</Button>                                     
                                  <Line   styleclass="ACop_LINE_line" linecolor="#cccccc" top="97%" />                                  
                           </Panel>                           
                           </mba:forEach>                           
                           </mba:if>

					

								<Panel  id="AcOpDetail__PNL_operative"   styleclass="ACop_PNL_submenuSP_Main"   >

                                  

                                  <Button id="AcOpDetail_BTN_2" name="AcOpDetail_BTN_2" type="button" styleclass="ACop_PNL_submenuBTN" value="details" anchor="AndroidTab_TransfersAdhoc&amp;menuId=ADPAY&amp;CP_TYPE=H&amp;TXN_TYPE=PMT&amp;DUMMY_TXN_TYPE=PMT_TRANSFER" ></Button>

                                 <Image imagesrc="unselected.png" umeenabled="false" width="100%" height="100%" left="0%" top="0%"/> 

                                  <Label  styleclass="ACop_LBL_submenuTitle" ><mba:message key="TransferSingle.HeaderLabel.Adhoc"/></Label>

                                  <Line     styleclass="ACop_LINE_line"    linecolor="#cccccc" top="97%" />

                           </Panel>

                      	  <Image imagesrc="blue_seperator.png" umeenabled="false" width="100%"

					valign="bottom" />

                  </Panel>



			<Panel id="AcTransfer_PNL_DetailContainer" styleclass="DetailCont_Style" layout="vertical" sepspacing="0">

			<Panel id="AcTransfer_PNL_btnPanel" styleclass="ButtonPaneL_Style"  >

			
				

					<Button id="TransferAc_BTN_accEnq" name="TransferAc_BTN_accEnq" anchor="AndroidTab_TransfersSingleUrl&amp;TabValue=SELFONE" styleclass="ButtonPaneLBTN_Style1" type="button">

						<mba:message key="TransferSingle.SingleLabel"/>

					</Button>

					

					<Button id="TransferAc_BTN_minStmt" name="TransferAc_BTN_minStmt" styleclass="ButtonPaneLBTN_Style2" type="button"

						anchor="AndroidTab_TransfersRecurring&amp;TabValue=SELFREC"><mba:message key="TransferSingle.RecLabel"/></Button>



					<Button id="TransferAc_BTN_tranHist" name="TransferAc_BTN_tranHist" styleclass="ButtonPaneLBTN_Style31" type="button"

						anchor="AndroidTab_TransfersView&amp;menuId=VSCHFT&amp;TabValue=TXNVIEW"><mba:message key="TransferSingle.ViewLabel"/></Button>

					
					<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false"

						styleclass="ButtonPaneLBTNSep_Style"/>


				</Panel>
			
				<Panel id="AcTransfer_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style">

					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
						<mba:Help/>
					</Panel>

					<Panel id="from" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleft">From</Label>
							<Select id="DEBIT_ACCOUNT" name="DEBIT_ACCOUNT" viewmode="picker" styleclass="Transfers_Dropdown_TransferBig">
								<mba:forEach items="${ValueObject1}" var="accounts" varStatus="frmindex"> 
								<Option value="<mba:out value="${frmindex.index}"/>"
									<mba:if test="${frmindex.index==0}">
									selected="1"
									</mba:if> 
									><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></Option>
								</mba:forEach> 
							</Select>
					</Panel>
					
					<Panel id="to" styleclass="Transfers_Panel_Components">

						<Label styleclass="ACop_LBL_accDetleft">
							<mba:message key="TransferSingle.ToLabel"/>
						</Label>
						<mba:choose>
						<mba:when test="${DUMMY_TXN_TYPE eq 'XFR_TRANSFER'}">
						<Label styleclass="ACop_LBL_accDetRightTransfer" top="17%">				
							<mba:out value="${ValueObject1[0].accountNickName}"/>-<mba:out value="${ValueObject1[0].accountNumber}" entity="ACCOUNTID"/>-Self
						</Label>
						</mba:when>
						<mba:otherwise>
						<Label styleclass="ACop_LBL_accDetRightTransfer" top="17%">				
							<mba:out value="${benefVoList[0].beneficiaryNickName}"/>-<mba:out value="${benefVoList[0].beneficiaryAccountNumber}" entity="ACCOUNTID"/>-Beneficiary
						</Label>
						</mba:otherwise>
						</mba:choose>

					</Panel>
	
				<Panel id="date" styleclass="Transfers_Panel_Components" sepspacing="0">
                      <Label styleclass="ACop_LBL_accDetleft"  >
                                      <mba:message key="TransferView.Date"/>  
                      </Label>
                      <Panel id="DateSmall" layout="horizontal"
				styleclass="Transfers_Panel_Components_Radio_View">                                                  
                    <Date id="TXN_DATE_FROM" name="TXN_DATE_FROM" format="<mba:message key="MBTab_DateFormat"/>" styleclass="Transfer_date_right_transfer"> 
                    ${fn:parseCurrentDateWithFormat(cm, MBTAB_DATE_FORMAT) }
                    </Date>
					<Date id="TXN_DATE_TO" name="TXN_DATE_TO" format="<mba:message key="MBTab_DateFormat"/>" styleclass="Transfer_date_right_View">
					${fn:parseCurrentDateWithFormat(cm, MBTAB_DATE_FORMAT) }
					</Date>
     			</Panel>
     			</Panel>
     			
     			 <Panel id="Details" styleclass="Transfers_Panel_Components_Radio_Details">
  						<Label styleclass="ACop_LBL_accDetleftDet"><mba:message key="TransferView.Details"/></Label> 
							<Panel id="holidayOptions"  layout="vertical"  sepspacing="0" left="34%" styleclass="Panel_Components_Radio_Small" >
									 <Panel id="holidaysOne"  layout="horizontal" sepspacing="24dp" styleclass="Transfers_Panel_Components_Radio_In">
  											<Input type="radio" id="TX" name="TX" value="single" checked="1" styleclass="Transfer_radio_right_date" /> 
  											<Label styleclass="ACop_LBL_accDetleft"><mba:message key="TransferView.radio.single"/></Label> 
  									  </Panel>
									 <Panel id="holidaysOne"  layout="horizontal" sepspacing="24dp" styleclass="Transfers_Panel_Components_Radio_In">
  											<Input type="radio" id="TX" name="TX" value="rec" styleclass="Transfer_radio_right_date" /> 
  											<Label styleclass="ACop_LBL_accDetleft"><mba:message key="TransferView.radio.recurring"/></Label> 
  									  </Panel>
									<Panel id="holidaysOne"  layout="horizontal" sepspacing="24dp" styleclass="Transfers_Panel_Components_Radio_In">
											 <Input type="radio" id="TX" name="TX" value="incomplete" styleclass="Transfer_radio_right_date" /> 
										     <Label styleclass="ACop_LBL_accDetleft"><mba:message key="TransferView.radio.incomplt"/></Label> 
								      </Panel>
									<Panel id="holidaysOne"  layout="horizontal" sepspacing="24dp" styleclass="Transfers_Panel_Components_Radio_In">
											  <Input type="radio" id="TX" name="TX" value="complete" styleclass="Transfer_radio_right_date" /> 
											  <Label styleclass="ACop_LBL_accDetleft"><mba:message key="TransferView.radio.complt"/></Label> 
									  </Panel>
  							</Panel>
  				</Panel>
     			
     				<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0" layout="horizontal" >
						<Button id="CancelRq" name="CancelRq" type="button"   bgimagesrc="secondary_action_grey.png" value="Login" styleclass="Button_rightGrey_TransferMain">
							<mba:message key="TransferSingle.Button.Reset"/>
						</Button>
						<mba:choose>
						<mba:when test="${DUMMY_TXN_TYPE eq 'XFR_TRANSFER'}">
						<Button id="GoRq" name="GoRq" type="submit" value="Login" bgimagesrc="primary_action_blue.png" styleclass="Button_rightGrey_TransferMainRight">
							<mba:message key="TransferSingle.Button.Go"/>
						</Button>
						</mba:when>
						<mba:otherwise>
						<Button id="GoBenfRq" name="GoBenfRq" type="submit" value="Login" bgimagesrc="primary_action_blue.png" styleclass="Button_rightGrey_TransferMainRight">
							<mba:message key="TransferSingle.Button.Go"/>
						</Button>
						</mba:otherwise>
						</mba:choose>
					</Panel>
			
			
					
						</Panel>
			</Panel>
		</Panel>
	</Panel>
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>

	<mba:mbparam/>

</Viewcontainer>
