<%@ include file="CommonInclude.jsp" %>



<Viewcontainer id="AndroidTab_TransfersCCPayRec" layout="vertical" bgimagesrc="fb_login_bg.png">

 <Panel id="AcOpDet_PNL_mastercanvas"  layout="vertical" styleclass="Page_PNL_mastercanvas" sepspacing="0" >

              <%@ include file="AndroidTab_Header.jsp" %>

		<Panel id="AcOpDet_PNL_Body" styleclass="MainLower_PNL" layout="horizontal" sepspacing="0" >

            <!-- Quick Links -->

            <%@ include file="AndroidTab_QuickLinks.jsp" %>  

			<!-- Submenus -->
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

				            		 	<Button id="ProceedButton1" name="ProceedButton1" type="button" value="Login" 

												anchor="AndroidTab_TransfersSingle&amp;TXN_TYPE=XFR&amp;DUMMY_TXN_TYPE=XFR_TRANSFER&amp;CREDIT_ACCOUNT=<mba:out value="${position.index}"/>&amp;menuId=SLFT&amp;CLICKED=TXN&amp;DUMMY_TXN_TYPE=XFR_TRANSFER" styleclass="ACop_PNL_submenuBTN">

											<mba:out value="${accounts.accountNickName}"/>-<mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>-Self

										</Button>

									</Panel>

							</mba:forEach>

											

									<mba:forEach items="${benefVoList}"  var="benf"  varStatus="position">

										<Panel  id="AcOpDetail__PNL_operative"   styleclass="ACop_PNL_submenuSP" >
										
										<Button id="ProceedButton1" name="ProceedButton1" type="button" value="Login"   

				                anchor="AndroidTab_TransfersSingleBenf&amp;TXN_TYPE=PMT&amp;CREDIT_ACCOUNT=<mba:out value="${position.index}"/>&amp;menuId=TPFT"  styleclass="ACop_PNL_submenuBTN">

						<mba:out  value="${benf.beneficiaryNickName}"/>-<mba:out  value="${benf.beneficiaryAccountNumber}"  entity="ACCOUNTID"/> - Beneficiary
											
											</Button>
											
										</Panel>

									</mba:forEach>
											
						
													           	 
				          
				         <mba:if test="${not empty(ValueObject4)}">
				           
				          <mba:forEach items="${CC_ACCOUNTS}" var="ccSummary" varStatus="position">
				          
                           <Panel id="AcOpDetail__PNL_cc"  styleclass="ACop_PNL_submenuSP"  >
                                  
                                  <mba:choose>
										<mba:when test="${position.index eq CREDIT_ACCOUNT}">
				            		 	
                                 		<Button id="ProceedButton1" name="ProceedButton1" type="button" value="Login"  anchor="AndroidTab_TransfersCCPayUrlRq&amp;CREDIT_ACCOUNT=<mba:out value="${position.index}"/>&amp;menuId=CCPY"  styleclass="ACop_PNL_submenuBTN11">

											Credit Card-<mba:out value="${ccSummary.cardNo}" entity="CREDITCARDNO"/>

										</Button>
                                 
                                 </mba:when>
                                 
				            			<mba:otherwise>
				            			
				            		 	<Button id="ProceedButton1" name="ProceedButton1" type="button" value="Login"  anchor="AndroidTab_TransfersCCPayUrlRq&amp;CREDIT_ACCOUNT=<mba:out value="${position.index}"/>&amp;menuId=CCPY"  styleclass="ACop_PNL_submenuBTN">

											Credit Card-<mba:out value="${ccSummary.cardNo}" entity="CREDITCARDNO"/>
											
										</Button>
                                
				            			</mba:otherwise>
				            			
				           	 		</mba:choose>
                                  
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

                         <Image imagesrc="blue_seperator.png" umeenabled="false" width="100%" valign="bottom" />

                     </Panel>


			<Panel id="AcTransfer_PNL_DetailContainer" styleclass="DetailCont_Style" layout="vertical" sepspacing="0">



				<Panel id="AcTransfer_PNL_btnPanel" styleclass="ButtonPaneL_Style"  >

				

					

					<Button id="TransferAc_BTN_accEnq" name="TransferAc_BTN_accEnq" anchor="AndroidTab_TransfersCCPayUrlRq&amp;TabValue=SELFONE" styleclass="ButtonPaneLBTN_Style1" type="button">

						<mba:message key="TransferSingle.SingleLabel"/>

					</Button>



					

					<Button id="TransferAc_BTN_minStmt" name="TransferAc_BTN_minStmt" styleclass="ButtonPaneLBTN_Style21" type="button"

						anchor="AndroidTab_TransfersCCPayUrlRq&amp;TabValue=SELFREC"><mba:message key="TransferSingle.RecLabel"/></Button>


					

					<Button id="TransferAc_BTN_tranHist" name="TransferAc_BTN_tranHist" styleclass="ButtonPaneLBTN_Style3" type="button"

						anchor="AndroidTab_TransfersCCPayUrlRq&amp;TabValue=VIEWCCPAY&amp;menuId=VCCFT&amp;TXN_TYPE=XFR"><mba:message key="TransferSingle.ViewLabel"/></Button>

					<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false"

						styleclass="ButtonPaneLBTNSep_Style"/>

				</Panel>

		<Panel id="AcTransfer_PNL_Workflow" layout="vertical"  vscrollable="true" styleclass="RightMainPaneL_Style">



			<Panel id="help" styleclass="Transfers_Panel_Components_Help">
						<mba:Help/>
			</Panel>
	    

	    <Panel id="from" styleclass="Transfers_Panel_Components">

	     	<Label id="AcTransfer_LBL_from" styleclass="ACop_LBL_accDetleft" >

				<mba:message key="TransferRecurring.FromLabel"/>

			</Label>

			

	  		<Select id="DEBIT_ACCOUNT" name="DEBIT_ACCOUNT" viewmode="picker" styleclass="Transfers_Dropdown_TransferBig">

							<mba:forEach items="${ValueObject1}" var="accounts" varStatus="position">                		

	                		<Option value="<mba:out value="${position.index}"/>"

	                			<mba:if test="${position.index==0}">

									selected="1"

								</mba:if>	

	    	            	><mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/></Option>

	        	    		</mba:forEach>  

			</Select>

		</Panel>

		

		<Panel id="to" styleclass="Transfers_Panel_Components">	

			

			<Label id="AcTransfer_LBL_to" styleclass="ACop_LBL_accDetleft">

				<mba:message key="TransferRecurring.ToLabel"/>

			</Label>

			<Label styleclass="ACop_LBL_accDetRightTransfer" >				

				<mba:out value="${ValueObject4[CREDIT_ACCOUNT].cardNo}" entity="CREDITCARDNO"/>

			</Label>

						

		</Panel>

		

		<Panel id="amount" styleclass="Transfers_Panel_Components">						    

	   		<Label id="AcTransfer_LBL_amt" styleclass="ACop_LBL_accDetleft">

				<mba:message key="TransferRecurring.AmtLabel"/>

			</Label>

			

			<Input id="ENTRY_AMT" name="ENTRY_AMT" size="16" type="number"  styleclass="BP_Text_right_TransferSmall" />

			

	</Panel>

	

	<Panel id="currency" styleclass="Transfers_Panel_Components">	

			 

			<Label id="AcTransfer_LBL_currency" styleclass="ACop_LBL_accDetleft" >

				<mba:message key="TransferRecurring.CurrLabel"/>

			</Label>

			

			<Select id="TXN_CRN" name="TXN_CRN" viewmode="picker" styleclass="Transfers_Dropdown_TransferBig">

				 <mba:forEach items="${CRN}" var="cocd" >                

	                <Option value="<mba:out value="${cocd.code}"/>"

	                	<mba:if test="${cocd.defaultValue==true}">

							selected="1"

						</mba:if>	

	    	        ><mba:out value="${cocd.code}"/></Option>

	        	</mba:forEach>   

			</Select>

			</Panel>

			

			<Panel id="freq" styleclass="Transfers_Panel_Components">	

			<Label id="AcTransfer_LBL_frequency" styleclass="ACop_LBL_accDetleft" >

				<mba:message key="TransferRecurring.FreqLabel"/>

			</Label>

			

			<Select id="REC_FREQ" name="REC_FREQ" viewmode="picker" styleclass="Transfers_Dropdown_TransferBig">

				<mba:forEach items="${DDMF}" var="cocd">                		

	                		<Option value="<mba:out value="${cocd.code}" />"

	    	            	><mba:out value="${cocd.description}" /></Option>

	        	</mba:forEach>  

			</Select>

			</Panel>

			

				
<Panel id="date" styleclass="Transfers_Panel_Components">
			<Label id="AcTransfer_LBL_NoOfdays" styleclass="ACop_LBL_accDetleft" >

				<mba:message key="TransferRecurring.DaysLabel"/>

			</Label>

			<Input id="FREQ_IN_DAYS" name="FREQ_IN_DAYS" type="number" size="5" placeholder="Enter if the Frequency is Every 'N' Days"  styleclass="BP_Text_right_TransferSmall_2" />
</Panel>

		<Panel id="date" styleclass="Transfers_Panel_Components">
			<Label id="AcTransfer_LBL_Date" styleclass="ACop_LBL_accDetleft" >

				<mba:message key="TransferRecurring.DateLabel"/>

			</Label>			 

			<Date id="TXN_DATE" name="TXN_DATE" format="<mba:message key="MBTab_DateFormat"/>"  styleclass="BP_date_right_transfer">				
				${fn:parseCurrentDateWithFormat(cm, MBTAB_DATE_FORMAT) }
			</Date>
			</Panel>

	<Panel id="date" styleclass="Transfers_Panel_Components">
			<Label id="AcTransfer_LBL_Installment" styleclass="ACop_LBL_accDetleft" >

				<mba:message key="TransferRecurring.InstLabel"/>

			</Label>			

			<Input id="TOT_NO_INST" name="TOT_NO_INST"  type="number"  size="5"  maxlength="5" styleclass="BP_Text_right_TransferSmall" />
	</Panel>
			
		
				

					
	<Panel id="date" styleclass="Transfers_Panel_Components">	
			<Label id="AcTransfer_LBL_remarks" styleclass="ACop_LBL_accDetleft" >

				<mba:message key="TransferRecurring.RemarksLabel"/>

			</Label>

			

			<Input id="REMARKS" name="REMARKS" type="text"  size="25" styleclass="BP_Text_right_Transfer"/>
	</Panel>
	    

	     	<Panel id="line" styleclass="Transfers_Panel_Components">

						<Image id="AcTransfer_IMG_line" imagesrc="fb_billpay_page_seperator.png" umeenabled="false"

							styleclass="ButtonPaneLBTNSepMid_Style" />



					</Panel>
					
					
					<Panel id="buttons" styleclass="Transfers_Panel_Components"  sepspacing="0"  layout="horizontal" >
						<Button id="Cancel" name="Cancel" type="button" bgimagesrc="secondary_action_grey.png" value="Login" anchor="AndroidTab_TransfersCCRecUrlRq"  
							  styleclass="Button_rightGrey_TransferMain">
							 <mba:message key="TransferSingle.Button.Reset"/>
						 </Button>
						 <Button id="RecTransferRq" name="RecTransferRq"  type="submit"  value="Login"  bgimagesrc="primary_action_blue.png"	 						
							  styleclass="Button_rightGrey_TransferMainRight"> 
							 <mba:message key="TransferSingle.Button.Continue"/>
						 </Button>
					</Panel>
					
					<Input type="text" id="UserType" name="UserType" value="<mba:out name="USER_TYPE" object="cache" scope="session"/>" hidden="1" />
				<Input type="text" id="MB_TXN_TYPE" name="MB_TXN_TYPE" value="CCRECPMT" hidden="1" />
			

				</Panel>
			</Panel>
		</Panel>
			
		</Panel>

	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>

	<mba:mbparam />


</Viewcontainer>	  