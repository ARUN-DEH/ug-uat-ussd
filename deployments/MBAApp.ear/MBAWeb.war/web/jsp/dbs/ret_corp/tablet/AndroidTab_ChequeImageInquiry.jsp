<%@ include file="CommonInclude.jsp" %>
<Viewcontainer id="AndroidTab_ChequeImageInquiry" layout="vertical" bgimagesrc="fb_login_bg.png">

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
							<Button  id="AcOpDetail_BTN_1" name="AcOpDetail_BTN_1" type="button" value="details" anchor="AndroidTab_ChequeImageInquiry_Update&amp;index=<mba:out value="${position.index}"/>&amp;TYPE=OPR&amp;CLICKED=CHQENQ" styleclass="ACop_PNL_submenuBTN11" ></Button>           	 			
						</mba:when>
	           			<mba:otherwise>
	           		 		<Button  id="AcOpDetail_BTN_1" name="AcOpDetail_BTN_1" type="button" value="details" anchor="AndroidTab_ChequeImageInquiry_Update&amp;index=<mba:out value="${position.index}"/>&amp;TYPE=OPR" styleclass="ACop_PNL_submenuBTN" ></Button>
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

						<Label styleclass="ACop_LBL_accDetleft"><mba:message key="View.AccountNumber"/></Label>

							<Label id="ACCOUNT_ID" name="ACCOUNT_ID" styleclass="ACop_LBL_accDetright">
							
							<mba:out value="${ValueObject1[0].accountNumber}" entity="ACCOUNTID"/>
						</Label>
						


					</Panel>
					
					
					<Panel id="from" styleclass="Transfers_Panel_Components">

						<Label styleclass="ACop_LBL_accDetleft"><mba:message key="View.CheckNumber"/></Label>

						<Input id="CHEQUE_NUMBER" name="CHEQUE_NUMBER" type="number" styleclass="BP_Text_right_Transfer" />
						
				
					</Panel>



					

					<Panel id="line" styleclass="Transfers_Panel_Components">
						<Image imagesrc="fb_billpay_page_seperator.png" umeenabled="false" styleclass="ButtonPaneLBTNSepMid_Style" />
					</Panel>
					

			<Panel id="buttons" sepspacing="0" layout="horizontal" styleclass="Transfers_Panel_Components">
				<Button id="BtnView" name="BtnView" type="submit" value="ChequeInq" bgimagesrc="primary_action_blue.png" styleclass="Button_rightGrey_TransferMain">
					<mba:message key="View.button"/>				
				</Button>
			</Panel>
			
			</Panel>	
			<Input type="text" id="helpPage" name="helpPage" value="AndroidTab_ChequeImage" hidden="1" />
		</Panel>	
		</Panel>
	</Panel>

	
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
   	<mba:mbparam/>

</Viewcontainer>
