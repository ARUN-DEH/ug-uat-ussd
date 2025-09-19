<%@ include file="CommonInclude.jsp" %>

<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<Viewcontainer id="AndroidTab_ChequesStopChq" layout="vertical" bgimagesrc="fb_login_bg.png" sepspacing="0" >	

	


	<Panel id="AcOpDet_PNL_mastercanvas"  layout="vertical" styleclass="Page_PNL_mastercanvas" sepspacing="0" >
             <%@include file="AndroidTab_Header.jsp" %>

		<Panel id="AcOpDet_PNL_Body" styleclass="MainLower_PNL" layout="horizontal" sepspacing="0" >                  
 				<!-- Quick Links -->
				<%@include file="AndroidTab_QuickLinks.jsp" %>	
		
<!-- Submenus -->
		<Panel id="AcOpdet_PNL_SubMenus" bgimagesrc="middlepane_bg.png" layout="vertical" styleclass="ACop_PNL_submenuMain" sepspacing="0" vscrollable="true">
			<Label styleclass="ACop_LBL_submenuTitle" >
				<mba:message key="Cheques.ChqBkReq.OpAccLbl"/>
			</Label>      
	    
	    <mba:forEach items="${ValueObject1}" var="accounts" varStatus="position">                 
			<Panel  id="AcOpDetail__PNL_operative"   styleclass="ACop_PNL_submenuSP" >			
					<mba:choose>
						<mba:when test="${position.index eq '0'}">							
							<Button  id="AcOpDetail_BTN_1" name="AcOpDetail_BTN_1" type="button" value="details" anchor="AndroidTab_ChequeStopDetails&amp;ACCT=<mba:out value="${position.index}"/>&amp;TYPE=OPR&amp;CLICKED=STOPCHQ" styleclass="ACop_PNL_submenuBTN11" ></Button>           	 			
						</mba:when>
	           			<mba:otherwise>
	           		 		<Button  id="AcOpDetail_BTN_1" name="AcOpDetail_BTN_1" type="button" value="details" anchor="AndroidTab_ChequeStopDetails&amp;ACCT=<mba:out value="${position.index}"/>&amp;TYPE=OPR" styleclass="ACop_PNL_submenuBTN" ></Button>
	           			</mba:otherwise>
				     </mba:choose>
				<Label  styleclass="ACop_LBL_submenuAcc1" >
					<mba:message key="Cheques.ChqBkReq.AccNbrLbl"/> <mba:out value="${accounts.accountNumber}" entity="ACCOUNTID" />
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


			<!-- Right Panel Top -->
			<Panel id="AcTransfer_PNL_DetailContainer" styleclass="DetailCont_Style" layout="vertical" sepspacing="0">
				<!-- Button Panel -->
				<%@include file="Androidtab_ChequesButtonPanel.jsp" %>	


				<!-- Right Panel bottom -->
				<Panel id="AcTransfer_PNL_Workflow" layout="vertical" sepspacing="0" vscrollable="true" styleclass="RightMainPaneL_Style">

					<Panel id="help" styleclass="Transfers_Panel_Components_Help">
						<mba:Help/>
					</Panel>

					<Panel id="from" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleftAdhoc">
							<mba:message key="Cheques.ChqEnq.AccountNbr"/>
						</Label>
		
						<Label styleclass="ACop_LBL_accDetright">
							<mba:out value="${ValueObject1[0].accountNumber}" entity="ACCOUNTID"/>
						</Label>
					</Panel>
					
					<Panel id="line" styleclass="Transfers_Panel_Components">
						<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false"
							styleclass="ButtonPaneLBTNSepMid_Style" />
					</Panel>
					
					<Panel id="addBen" sepspacing="0" styleclass="Transfers_Panel_Components">
					  <Panel id="stopChequeSeries" layout="horizontal" sepspacing="0"  styleclass="Transfers_Panel_Components_Radio_View1">
						<Input id="ChequeTypeRadio" name ="ChequeTypeRadio" type="radio" styleclass="Chkbox_IMG"  value="Single" checked="1" />
						<Label styleclass="ACop_LBL_accDetleftAdhoc" ><mba:message key="Cheques.StopCheque.SelectSingle"/></Label>
				   </Panel>
				
					<Panel id="DateSmall" layout="horizontal"  sepspacing="24dp"  styleclass="Transfers_Panel_Components_Radio_View"> 
						<Input id="CHEQUENO" name="CHEQUENO" type="number" styleclass="BP_Text_right_ServiceBig"  placeholder="Cheque Number"/>
					</Panel>
				 </Panel>
					<Panel id="line" styleclass="Transfers_Panel_Components">
						<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false"
							styleclass="ButtonPaneLBTNSepMid_Style" />
					</Panel>
					

					<Panel id="addBen" sepspacing="0" styleclass="Transfers_Panel_Components">
					    <Panel id="stopChequeSeries" layout="horizontal" sepspacing="0"  styleclass="Transfers_Panel_Components_Radio_View1"> 
							<Input id="ChequeTypeRadio" name="ChequeTypeRadio" type="radio" styleclass="Chkbox_IMG" value="Series"  />
							<Label styleclass="ACop_LBL_accDetleftAdhoc"><mba:message key="Cheques.StopCheque.SelectSeries"/></Label>
						</Panel>
						
						<Panel id="DateSmall" layout="horizontal"  sepspacing="24dp"  styleclass="Transfers_Panel_Components_Radio_View"> 
							<Input id="ChequeNoStart" name="ChequeNoStart" type="number" placeholder="Starting Cheque Number" styleclass="Transfer_date_right_transfer" />
							<Input id="ChequeNoEnd"  name="ChequeNoEnd" type="number" placeholder="Ending Cheque Number" styleclass="Transfer_date_right_View" />
						</Panel>
				   </Panel>
				   
				<Panel id="line" styleclass="Transfers_Panel_Components">
						<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false"
							styleclass="ButtonPaneLBTNSepMid_Style" />
					</Panel>
					
					<Panel id="from" styleclass="Transfers_Panel_Components">
						<Label styleclass="ACop_LBL_accDetleftAdhoc"><mba:message key="Cheques.StopCheque.Reason"/></Label>
						
						<Select viewmode="picker" id="REASON" name="REASON" placeholder="select" styleclass="Transfers_Dropdown_ServiceBig">
						<mba:forEach items="${ValueObject2}" var="stopCheque">
		                		<mba:set var="reason"><mbaParams:value key="reason"/></mba:set>
		                		<Option value="<mba:out value="${stopCheque.code}" />"
		                			<mba:if test='${reason eq stopCheque.description}'>
										selected="1"
									</mba:if>	
		    	            	><mba:out value="${stopCheque.description}" /></Option>
	        	    		</mba:forEach>     
					</Select>
					</Panel>

					<Panel id="line" styleclass="Transfers_Panel_Components">
						<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false"
							styleclass="ButtonPaneLBTNSepMid_Style" />

					</Panel>


<Panel id="buttons" styleclass="Transfers_Panel_Components" sepspacing="0" layout="horizontal">
	<Button id="ChequeReset" type="button" value="Login" bgimagesrc="secondary_action_grey.png" styleclass="Button_rightGrey_TransferMain" anchor="AndroidTab_StopChequeDisplay" ><mba:message key="Cheques.StopCheque.Reset"/></Button>
	<Button id="ChequeContinue" name="ChequeContinue" type="submit" value="Login" bgimagesrc="primary_action_blue.png" styleclass="Button_rightGrey_TransferMainRight"><mba:message key="Cheques.StopCheque.Continue"/></Button>
</Panel>
<Input type="text" id="ACCT" name="ACCT" value="<mba:out value="0" />"  hidden="1" />	
<Input type="text" id="SELECT_ID" name="SELECT_ID" value="<mba:out value="0" />"  hidden="1" />
 <Input type="text" id="FMB_PAGE" name="FMB_PAGE" value="AndroidTab_ChequesStopChq" hidden="1" />
<Input type="text" id="ACCOUNT_ID" name="ACCOUNT_ID" value="<mba:out value="${ValueObject1[0].accountNumber}" />" hidden="1" />
<Input type="text" id="USERCHOSENACCID" name="USERCHOSENACCID" value="<mba:out value="${ValueObject1[0].accountNumber}" object="USERCHOSENACCID"/>" hidden="1" />
				</Panel>
				</Panel>
				</Panel>
				</Panel>
<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
<mba:mbparam/>
</Viewcontainer>
