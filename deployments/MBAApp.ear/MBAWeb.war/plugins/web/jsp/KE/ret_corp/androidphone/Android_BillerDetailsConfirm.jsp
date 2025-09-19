<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
<c:set var="billerName" value="${requestScope['UI_CACHE_MANAGER'].cache['BILLER_NAME']}"/>
<c:set var="billersIndex"  value="${requestScope['UI_CACHE_MANAGER'].cache['BILLER_INDEX']}"/>
<c:set var="payeeFormat"  value="${requestScope['UI_CACHE_MANAGER'].cache['PAYEE_FORMAT']}" />
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<c:set var="delim" value="#" scope="request"></c:set>
<Android_AddNewBillerDetalsConfirm>
	<HeaderCustom>
		<Type>Custom</Type>
		<DataTypeName>PageHead</DataTypeName>
		<Data>
			<Style1>FBHeadingLeft</Style1>
			<Name>Add Biller</Name>
			<HeadIndicator>NotHead</HeadIndicator>
			<Dummy1>NA</Dummy1>
			<Dummy2>NA</Dummy2>
			<Dummy3>NA</Dummy3>
			<Dummy4>NA</Dummy4>
			<Dummy5>NA</Dummy5>

			<Icon1>alertson_normal.png</Icon1>
			<Link1>NoPageLink</Link1>

			<Icon2>statistics_normal.png</Icon2>
			<Link2>NoPageLink </Link2>

			<Icon3>sale_normal.png</Icon3>
			<Link3>NoPageLink </Link3>

			<Icon4>favourite_normal.png</Icon4>
			<Link4>NoPageLink</Link4>

			<Icon5>preferences_normal.png</Icon5>
			<Link5>NoPageLink</Link5>

			<Himg1>More_icon.png</Himg1>
			<Hlink1>NoPageLink</Hlink1>
			
			<mba:Help/>
			
			<Endflg>EndHere</Endflg>
			<Flg>Y</Flg>

		</Data>
	</HeaderCustom>




	<DivDataType>
		<Type>DIVStart</Type>
		<Style>akhil_fbSearchTransactiondiv</Style>
		<Value>DivDataType</Value>
	</DivDataType>
	
	<Combo1>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				
					<Display>
						<Type>Display</Type>
						<Content>Biller Name</Content>
						<Style>FBret_disp11</Style>
					</Display>
				
			</List>
			<List>
				<xxxx>
					<Cheques>
						<Type>Display</Type>
						<Content>${fn:split(billerName,delim)[0]}</Content>
						<Style>FBret_disp22</Style>
					</Cheques>
				</xxxx>
			</List>
		</ComboList>
	</Combo1>
	
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>

	
	
	<Combo1>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				
					<Display>
						<Type>Display</Type>
						<Content>Biller Type</Content>
						<Style>FBret_disp11</Style>
					</Display>
				
			</List>
			<List>
				<xxxx>
					<BILLER_TYPE_DESC>
						<Type>Display</Type>
						<Content><mba:out name="BillerTypeDesc" object="cache" /></Content>
						<Style>FBret_disp22</Style>
					</BILLER_TYPE_DESC>
				</xxxx>
			</List>
		</ComboList>
	</Combo1>
	
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	
	<Combo1>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				
					<Display>
						<Type>Display</Type>
						<Content>Nick Name</Content>
						<Style>FBret_disp11</Style>
					</Display>
				
			</List>
			
						<List>
							<xxxx>
								<Display>
									<Type>Display</Type>
									<Content><mba:out name="BILLER_NICK_NAME" object="cache" /></Content>
									<Style>FBret_disp22</Style>
								</Display>
							</xxxx>
						</List>
						</ComboList>
	</Combo1>
	
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	
	<Combo1>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				
					<Display>
						<Type>Display</Type>
						<Content>Subscription Date</Content>
						<Style>FBret_disp11</Style>
					</Display>
				
			</List>
			<List>
				<xxxx>
					<Cheques>
						<Type>Display</Type>
						<Content><mba:transactionDate tagName="TXN_DATE"/></Content>
						<Style>FBret_disp22</Style>
					</Cheques>
				</xxxx>
			</List>
		</ComboList>
	</Combo1>
	
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	
	<c:set var="selectedBiller" value="${ValueObject5[billersIndex]}" ></c:set>	
	<c:set var ="fields" value="${fn:split(payeeFormat,':t')}" />
	<c:if test="${fn:length(fn:trim(payeeFormat))>0}" > 
		<c:forEach items="${fields}" var="field" varStatus="i">
	
		
		
		<Combo6>
			<Type>Combo</Type>
			<Style>combo1Style_Act</Style>
			<ComboList>
				<List>
					<Text>
						<Type>Display</Type>
						<Content>${fn:trim(fn:split(field,'|')[0])}</Content>
						<Style>FBret_disp11</Style>
					</Text>
				</List>
				<List> 
				<c:set value="ConsumerCode${i.index}" var="fieldName"></c:set>
					<ConsumerCode${i.index}>
						<Type>Display</Type>
						<Content>${param[fieldName]}</Content>										
						<Style>FBret_disp22</Style>
					</ConsumerCode${i.index}>
				</List>
			</ComboList>
				
		
		</Combo6>
		</c:forEach>
	</c:if>
	
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	

<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>

<Combo1>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				
					<Display>
						<Type>Display</Type>
						<Content>Auto Pay Required</Content>
						<Style>FBret_disp11</Style>
					</Display>
				
			</List>
			<List>
				<xxxx>
					<Cheques> 
						<Type>Display</Type>
						<Content><mba:out name="AutoPayRequired" object="cache" /></Content>
						<Style>FBret_disp22</Style>
					</Cheques>
				</xxxx>
			</List>
		</ComboList>
	</Combo1>
	
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	<mba:set var="autoPay" value="Yes"></mba:set>
	<mba:set var="autoPayRq" value="${cm.cache['AutoPayRequired']}"></mba:set>
	<mba:choose>
	<mba:when test="${autoPayRq eq autoPay}">
		
<Combo1>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				
					<Display>
						<Type>Display</Type>
						<Content>Auto Pay Mode</Content>
						<Style>FBret_disp11</Style>
					</Display>
				
			</List>
			<List>
				<xxxx>
					<Cheques> 
						<Type>Display</Type>
									<Content><mba:out name="AutoPayMode" object="cache" /></Content>
									<Style>FBret_disp22</Style>
					</Cheques>
				</xxxx>
			</List>
		</ComboList>
	</Combo1>
	
	<mba:set var="autoPayMode" value="Limit Amount"></mba:set>
	<mba:set var="autoPayM" value="${cm.cache['AutoPayMode']}"></mba:set>
	<mba:choose>
	<mba:when test="${autoPayM eq autoPayMode}">

<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	

<Combo1>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				
					<Display>
						<Type>Display</Type>
						<Content>Limit Amount</Content>
						<Style>FBret_disp11</Style>
					</Display>
				
			</List>
			<List>
				<xxxx>
					<Cheques> 
						<Type>Display</Type>
									<Content><mba:out name="BILLER_LIMIT_AMOUNT" object="cache" /></Content>
									<Style>FBret_disp22</Style>
					</Cheques>
				</xxxx>
			</List>
		</ComboList>
	</Combo1>
	</mba:when>
	</mba:choose>
<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	
	
<Combo1>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			<List>
				
					<Display>
						<Type>Display</Type>
						<Content>Debit Account</Content>
						<Style>FBret_disp11</Style>
					</Display>
				
			</List>
			<List>
				<xxxx>
					<Cheques> 
						<Type>Display</Type>
									<Content><mba:out name="DebitAccount" object="cache" entity="ACCOUNTID"/></Content>
									<Style>FBret_disp22</Style>
					</Cheques>
				</xxxx>
			</List>
		</ComboList>
	</Combo1>
	

</mba:when>
</mba:choose>

	
	<!-- 
		<xxxx>
		<Display>
			<Type>Display</Type>
			<Content>Transaction Password</Content>
			<Style>Akh_FBAmount1</Style>
		</Display>
	</xxxx>

	<xxxx>
		<Account>
			<Type>Password</Type>
			<Value></Value>
			<Placeholder></Placeholder>
			<Style>Akh_FBText2_Last</Style>						
		</Account>
	</xxxx>
	-->
	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>
	
	<Combo1>
		<Type>Combo</Type>
		<Style>FBretHorizontalAlign</Style>
		<ComboList>
			
					<Display>
						<Type>Display</Type>
						<Content>Remarks</Content>
						<Style>FBret_disp11</Style>
					</Display>
			
					<Remarks>
						<Type>Text</Type>
						<Value></Value>
						<Size>25</Size>
						<Rqd></Rqd>
						<Style>Akh_FBText5</Style>
					</Remarks>
				
		</ComboList>
	</Combo1>
	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	
	<mba:authorization/>

	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>
	

	<ButtonCombo>
		<Type>Combo</Type>
		<Style>FBRetailComboStyle</Style>
		<ComboList>
			<List>
				<ButtonCancel>
					<Type>Button</Type>
					<DisplayType>Button</DisplayType>
					<Value>Cancel</Value>
					<Style>FBcancel_button</Style>
					<OnClick>Android_PaymentMenu</OnClick>
				</ButtonCancel>
			</List>
			<List>
				<Submit>
					<Type>Button</Type>
					<DisplayType>Submit</DisplayType>
					<Value>Submit</Value>
					<Style>FB_myFBSubmit</Style>
					<OnClick>Android_BillerAddResult</OnClick>
				</Submit>
			</List>
		</ComboList>
	</ButtonCombo>
	<DivDataType>
		<Type>DIVEnd</Type>
		<Value>DivDataType</Value>
	</DivDataType>
	 <BILLER_TYPE>
		<Type>HiddenDisplay</Type>
		<Content>${fn:split(billerName,delim)[2] }</Content>
	</BILLER_TYPE>
	<BILLER_ID>
		<Type>HiddenDisplay</Type>
		<Content>${fn:split(billerName,delim)[1] }</Content>
	</BILLER_ID>
	<SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	<mba:mbparam/>


<Back>
               <Type>Custom</Type>
				<DataTypeName>CustomBack</DataTypeName>
              <Data>
                        <BackRqd>Y</BackRqd>
              </Data>        
    </Back>
</Android_AddNewBillerDetalsConfirm>

