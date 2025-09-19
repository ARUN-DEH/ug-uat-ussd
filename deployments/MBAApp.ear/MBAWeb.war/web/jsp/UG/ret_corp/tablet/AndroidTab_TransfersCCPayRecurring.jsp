<%@ include file="CommonInclude.jsp" %>



<Viewcontainer id="AndroidTab_TransfersCCPayRecurring" layout="vertical" bgimagesrc="fb_login_bg.png" sepspacing="0" pagetype="update">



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

	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>

	<mba:mbparam />

</Viewcontainer>	  