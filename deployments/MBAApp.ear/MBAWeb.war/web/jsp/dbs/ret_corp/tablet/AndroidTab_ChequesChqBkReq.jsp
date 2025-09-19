<%@ include file="CommonInclude.jsp" %>	

<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>

<Viewcontainer id="AndroidTab_ChequesChqBkReq" layout="vertical" bgimagesrc="fb_login_bg.png">
	<Panel id="AcOpDet_PNL_mastercanvas"  layout="vertical" styleclass="Page_PNL_mastercanvas" sepspacing="0" >       	
		<%@include file="AndroidTab_Header.jsp" %>
		<Panel id="AcOpDet_PNL_Body" styleclass="MainLower_PNL" layout="horizontal" sepspacing="0" >                  
			<%@include file="AndroidTab_QuickLinks.jsp" %>
			<Panel id="AcOpdet_PNL_SubMenus" bgimagesrc="middlepane_bg.png" layout="vertical" styleclass="ACop_PNL_submenuMain" sepspacing="0" vscrollable="true" >                           
            	<Label styleclass="ACop_LBL_submenuTitle" >
            		<mba:message key="Cheques.ChqBkReq.OpAccLbl"/>
            	</Label>                
                 
                 <mba:forEach items="${ValueObject1}" var="accounts" varStatus="position">                 
                <Panel  id="AcOpDetail__PNL_operative"   styleclass="ACop_PNL_submenuSP" sepspacing="0" >                
                	<mba:choose>
						<mba:when test="${position.index eq '0'}">
                			<Button  id="AcOpDetail_BTN_1" name="AcOpDetail_BTN_1" type="button" value="details" anchor="AndroidTab_ChequesChqBkReqDetailURLRq&amp;ACCT=<mba:out value="${position.index}"/>&amp;CLICKED=CHQBKREQ" styleclass="ACop_PNL_submenuBTN11" ></Button>           	 			
						</mba:when>
	           			<mba:otherwise>
                			<Button  id="AcOpDetail_BTN_1" name="AcOpDetail_BTN_1" type="button" value="details" anchor="AndroidTab_ChequesChqBkReqDetailURLRq&amp;ACCT=<mba:out value="${position.index}"/>&amp;CLICKED=CHQBKREQ" styleclass="ACop_PNL_submenuBTN" ></Button>
	           			</mba:otherwise>
				     </mba:choose>
				     
                   	<Label  styleclass="ACop_LBL_submenuAcc1" >
                   		<mba:message key="Cheques.ChqBkReq.AccNbrLbl"/> <mba:out value="${accounts.accountNumber}" entity="ACCOUNTID"/>
                   	</Label>
                   	<Label  styleclass="ACop_LBL_submenuAcc2" >
                   		<mba:message key="Cheques.ChqBkReq.AccBalLbl"/><mba:out value="${accounts.accountBalance}"/>
                   	</Label>
                    <Label  styleclass="ACop_LBL_submenuAcc3" >
                    <mba:message key="Cheques.ChqBkReq.AccTypLbl"/><mba:out value="${accounts.subAccountTypeToDescription}"/>
                    </Label>                   	
                  	<Line  styleclass="ACop_LINE_line"    />
             	</Panel>             	
             	</mba:forEach>
             	                           
                <Image imagesrc="blue_seperator.png" umeenabled="false" styleclass="SubLineImgStyle" />                
         	</Panel>

			<Panel id="AcTransfer_PNL_DetailContainer" styleclass="DetailCont_Style" layout="vertical" sepspacing="0">
				<!-- Button Panel -->
				<%@include file="Androidtab_ChequesButtonPanel.jsp" %>			


	<Panel id="AcTransfer_PNL_Workflow" layout="vertical" sepspacing="0" vscrollable="true" styleclass="RightMainPaneL_Style">
			
        			<Panel id="help" styleclass="Transfers_Panel_Components_Help">
						<mba:Help/>
					</Panel>

					<Panel id="from" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleftAdhoc">
							<mba:message key="Cheques.ChqBkReq.FromAccLbl"/>
						</Label>
		
					<Label styleclass="ACop_LBL_accDetright">
							<mba:out value="${ValueObject1[0].accountNumber}" entity="ACCOUNTID"/>
					</Label>
				
					</Panel>

					<Panel id="to" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleftAdhoc">
							<mba:message key="Cheques.ChqBkReq.TotalChqLbl"/>
						</Label>
						
						<Select id="Leaves" name="Leaves" viewmode="picker" placeholder="Select" styleclass="Transfers_Dropdown_ServiceBig">
							<mba:out name="NO_OF_CHEQ_NEW_CHEQ_TABLET" object="cache"/>
						</Select>
					</Panel>

					<Panel id="chargeAccount" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleftAdhoc">
							<mba:message key="Cheques.ChqBkReq.ChargeAccLbl"/>
						</Label>

						<Select id="ChargeAccountID" name="ChargeAccountID" viewmode="picker" placeholder="Select" styleclass="Transfers_Dropdown_ServiceBig">
							<mba:out name="FROM_ACCOUNTS_NEW_CHEQ_TABLET" object="cache"/>
						</Select>
					</Panel>

					<Panel id="currency" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleftAdhoc">
							<mba:message key="Cheques.ChqBkReq.AddNameLbl"/>
						</Label>

						<Input id="AddresseeName" name="AddresseeName" type="text" styleclass="BP_Text_right_ServiceBig" />
					</Panel>
		
					<Panel id="frequency" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleftAdhoc">
							<mba:message key="Cheques.ChqBkReq.Add1Lbl"/>
						</Label>
						
						<Input id="Address1" name="Address1" type="text" styleclass="BP_Text_right_ServiceBig" />
					</Panel>
					
					<Panel id="days" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleftAdhoc">
							<mba:message key="Cheques.ChqBkReq.Add2Lbl"/>
						</Label>

						<Input id="Address2" name="Address2" type="text" styleclass="BP_Text_right_ServiceBig" />
					</Panel>
					
					<Panel id="date" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleftAdhoc">
							<mba:message key="Cheques.ChqBkReq.CityLbl"/>
						</Label>

						<Input id="Address3" name="Address3" type="text" styleclass="BP_Text_right_ServiceBig" />
					</Panel>
					
					<Panel id="state" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleftAdhoc">
							<mba:message key="Cheques.ChqBkReq.StateLbl"/>
						</Label>

						<Input id="Address4" name="Address4" type="text" styleclass="BP_Text_right_ServiceBig" />
					</Panel>
				
					<Panel id="line" styleclass="Transfers_Panel_Components">
						<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" />
					</Panel>			
					
					<Panel id="remarks" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleftAdhoc">
							<mba:message key="Cheques.ChqBkReq.TxnRemarksLbl"/>
						</Label>
						
						<Input id="Remarks" name="Remarks" type="text" styleclass="BP_Text_right_ServiceBig" />
					</Panel>

					<Panel id="line" styleclass="Transfers_Panel_Components">
						<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" />
					</Panel>

				<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0" layout="horizontal" >
					<Button id="Reset" name="Reset" type="button" value="Reset" bgimagesrc="secondary_action_grey.png" anchor="AndroidTab_ChequesChqBkReqDisplay&amp;TYPE=OPR&amp;menuId=CHQINQ&amp;CLICKED=CHQBKREQ&amp;ACCT=0" styleclass="Button_rightGrey_TransferMain">
						<mba:message key="Cheques.ChqBkReq.BtnReset"/>
					</Button>
						
					<Button id="SubmitOfflineRq" name="SubmitOfflineRq" type="submit" value="SubmitOfflineRq" bgimagesrc="primary_action_blue.png" styleclass="Button_rightGrey_TransferMainRight">
						<mba:message key="Cheques.ChqBkReq.BtnContinue"/>
					</Button>
				</Panel>
				
			<Input type="text" id="HiddenHead" name="HiddenHead"  value="New Chequebook request" hidden="1" />
			<Input type="text" id="REQUESTID" name="REQUESTID" value="CHK" hidden="1" />
			<Input type="text" id="ACCT" name="ACCT" value="0" hidden="1" />	
			<Input type="text" id="USERCHOSENACCID" name="USERCHOSENACCID" value="<mba:out value="${ValueObject1[0].accountNumber}" object="USERCHOSENACCID"/>" hidden="1" />		
			<Input type="text" id="AccountID" name="AccountID" value="<mba:out value="${FROM_ACCOUNTS_NEW_FROM_ACCOUNT[0]}" />" hidden="1" />							
			</Panel>			
		</Panel>
		</Panel>
	</Panel> 
	
	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
   	<mba:mbparam/>
   	 
</Viewcontainer>