<%@ include file="CommonInclude.jsp" %>
<CreditCardRecurringPaymentPreview>

	<Header>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<WelcomeNote>
					<Type>Display</Type>
					<Content>${CURRENTPROFILELABEL}</Content>
					<Style>userNameStyle</Style>
				</WelcomeNote>
			</List>

			<List>
				<Space1>
					<Type>Space</Type>
					<Value>&amp;#32;</Value>
				</Space1>
			</List>

			<List>
				<CurrentProfileDisp>${USERALIASNAME}</CurrentProfileDisp>
			</List>
		</ComboList>
	</Header>

	<LineBreak1>
		<Type>Line</Type>
		<Style>clsLine</Style>
	</LineBreak1>

	<Combo1>
		<Type>Combo</Type>
		<Style>headerBarText</Style>
		<ComboList>
			<List>
				<__BACK__>
					<Type>Button</Type>
					<BtnValue></BtnValue>
					<Style>btnBack</Style>
					<ScaleFactor>.2</ScaleFactor>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</__BACK__>
			</List>

			<List>
				<Step1>
					<Type>Display</Type>
					<Content>Credit Card Payment</Content>
					<Style>headerText</Style>
				</Step1>
			</List>

			<List>
				<LogOut>
					<Type>Button</Type>
					<BtnValue></BtnValue>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnLogOut</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</LogOut>
			</List>
			<mba:Help/>
			<List>
				<HOMETAG>
					<Type>Button</Type>
					<BtnValue></BtnValue>
					<ScaleFactor>.2</ScaleFactor>
					<Style>btnHome</Style>
					<DisplayType>Submit</DisplayType>
					<ValidationEnabled>False</ValidationEnabled>
				</HOMETAG>
			</List>

		</ComboList>
	</Combo1>

	<linebreak>
		<Type>LineBreak</Type>
	</linebreak>
	
	<Combo1>
		<Type>Combo</Type>
		<Style>breadcrumbBar</Style>
		<ComboList>
			<mba:choose>
				<mba:when test="${USER_TYPE == '1'}">
					<List>
						<Step1>
							<Type>HyperlinkDisplay</Type>
							<Content>Step1</Content>
							<mba:url>Step_2</mba:url>
							<Style>breadcrumbTextLink</Style>
						</Step1>
					</List>
					<List>
						<Image1>
							<Type>Image</Type>
							<ImgSrc>default_iNav_INAVIcon.png</ImgSrc>
							<AltText>>></AltText>
							<Style>breadcrumbActiveText</Style>
						</Image1>
					</List>
					<List>
						<Step1>
							<Type>HyperlinkDisplay</Type>
							<Content>Step2</Content>
							<mba:url>Step_1</mba:url>
							<Style>breadcrumbTextLink</Style>
						</Step1>
					</List>
					<List>
						<Image1>
							<Type>Image</Type>
							<ImgSrc>default_iNav_INAVIcon.png</ImgSrc>
							<AltText>>></AltText>
							<Style>breadcrumbActiveText</Style>
						</Image1>
					</List>
					<List>
						<Step2>
							<Type>Display</Type>
							<Content>Step3</Content>
							<Style>breadcrumbActiveText</Style>
						</Step2>
					</List>
				</mba:when>
				<mba:otherwise>
					<List>
						<Step1>
							<Type>HyperlinkDisplay</Type>
							<Content>Step1</Content>
							<mba:url>Step_3</mba:url>
							<Style>breadcrumbTextLink</Style>
						</Step1>
					</List>
					<List>
						<Image1>
							<Type>Image</Type>
							<ImgSrc>default_iNav_INAVIcon.png</ImgSrc>
							<AltText>>></AltText>
							<Style>breadcrumbActiveText</Style>
						</Image1>
					</List>
					<List>
						<Step2>
							<Type>HyperlinkDisplay</Type>
							<Content>Step2</Content>
							<mba:url>Step_2</mba:url>
							<Style>breadcrumbTextLink</Style>
						</Step2>
					</List>
					<List>
						<Image2>
							<Type>Image</Type>
							<ImgSrc>default_iNav_INAVIcon.png</ImgSrc>
							<AltText>>></AltText>
							<Style>breadcrumbActiveText</Style>
						</Image2>
					</List>
					<List>
						<Step2>
							<Type>HyperlinkDisplay</Type>
							<Content>Step3</Content>
							<mba:url>Step_1</mba:url>
							<Style>breadcrumbTextLink</Style>
						</Step2>
					</List>
					<List>
						<Image2>
							<Type>Image</Type>
							<ImgSrc>default_iNav_INAVIcon.png</ImgSrc>
							<AltText>>></AltText>
							<Style>breadcrumbActiveText</Style>
						</Image2>
					</List>
					<List>
						<Step3>
							<Type>Display</Type>
							<Content>Step4</Content>
							<Style>breadcrumbActiveText</Style>
						</Step3>
					</List>
				</mba:otherwise>
			</mba:choose>
		</ComboList>
	</Combo1>
	
	<linebreak>
		<Type>LineBreak</Type>
	</linebreak>

	<Combo1>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<TextDisplay>
					<Type>Display</Type>
					<Content>From</Content>
					<Style>BodytextCol1</Style>
				</TextDisplay>
			</List>
			<List>
				<TextDisplayFrom>
					<Type>Display</Type>
					<Content><mba:out value="${ValueObject1[DEBIT_ACCOUNT].accountNumber}" entity="ACCOUNTID" /></Content>
					<Style>BodytextCol2</Style>
				</TextDisplayFrom>
			</List>
		</ComboList>
	</Combo1>

	<Combo1>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<TextDisplay>
					<Type>Display</Type>
					<Content>To</Content>
					<Style>BodytextCol1</Style>
				</TextDisplay>
			</List>
			<List>
				<TextDisplayTo>
					<Type>Display</Type>
					<mba:choose>
						<mba:when test="${empty(CREDIT_ACCOUNT)}">
							<Content><mba:out value="${ValueObject5.cardNo}" entity="CREDITCARDNO" /></Content>
						</mba:when>
						<mba:otherwise>
							<Content><mba:out value="${ValueObject4[CREDIT_ACCOUNT].cardNo}" entity="CREDITCARDNO" /></Content>
						</mba:otherwise>
					</mba:choose>
					<Style>BodytextCol2</Style>
				</TextDisplayTo>
			</List>
		</ComboList>
	</Combo1>

	<Combo1>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<TextDisplay>
					<Type>Display</Type>
					<Content>Amount</Content>
					<Style>BodytextCol1</Style>
				</TextDisplay>
			</List>
			<List>
				<TextDisplayAmount>
					<Type>Display</Type>
					<Content>${ENTRY_AMT}</Content>
					<Style>BodytextCol2</Style>
				</TextDisplayAmount>
			</List>
		</ComboList>
	</Combo1>
	
	<Combo1>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<TextDisplay>
					<Type>Display</Type>
					<Content>Currency</Content>
					<Style>BodytextCol1</Style>
				</TextDisplay>
			</List>
			<List>
				<TextDisplayCurrency>
					<Type>Display</Type>
					<Content>${TXN_CRN}</Content>
					<Style>BodytextCol2</Style>
				</TextDisplayCurrency>
			</List>
		</ComboList>
	</Combo1>

	<Combo1>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<TextDisplay>
					<Type>Display</Type>
					<Content>Exchange Rate</Content>
					<Style>BodytextCol1</Style>
				</TextDisplay>
			</List>
			<List>
				<TextDisplayExchangeRate>
					<Type>Display</Type>
					<Content>${EXCHANGE_RATE}</Content>
					<Style>BodytextCol2</Style>
				</TextDisplayExchangeRate>
			</List>
		</ComboList>
	</Combo1>

	<Combo1>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<TextDisplay>
					<Type>Display</Type>
					<Content>Date</Content>
					<Style>BodytextCol1</Style>
				</TextDisplay>
			</List>
			<List>
				<TextDisplayDate>
					<Type>Display</Type>
					<Content><mba:out name="TXN_DATE" object="cache" /></Content>
					<Style>BodytextCol2</Style>
				</TextDisplayDate>
			</List>
		</ComboList>
	</Combo1>

	<Combo1>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<TextDisplay>
					<Type>Display</Type>
					<Content>Frequency</Content>
					<Style>BodytextCol1</Style>
				</TextDisplay>
			</List>
			<List>
				<TextDisplayFrequency>
					<Type>Display</Type>
					<Content>${DDMF_MAP[REC_FREQ]}</Content>
					<Style>BodytextCol2</Style>
				</TextDisplayFrequency>
			</List>
		</ComboList>
	</Combo1>

	<Combo1>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<TextDisplay>
					<Type>Display</Type>
					<Content>No. Of Days</Content>
					<Style>BodytextCol1</Style>
				</TextDisplay>
			</List>
			<List>
				<TextDisplayNoOfDays>
					<Type>Display</Type>
					<Content>${FREQ_IN_DAYS}</Content>
					<Style>BodytextCol2</Style>
				</TextDisplayNoOfDays>
			</List>
		</ComboList>
	</Combo1>

	<Combo1>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<TextDisplay>
					<Type>Display</Type>
					<Content>No. Of Installments</Content>
					<Style>BodytextCol1</Style>
				</TextDisplay>
			</List>
			<List>
				<TextDisplayNoOfInstallments>
					<Type>Display</Type>
					<Content>${TOT_NO_INST}</Content>
					<Style>BodytextCol2</Style>
				</TextDisplayNoOfInstallments>
			</List>
		</ComboList>
	</Combo1>

	<Combo1>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<TextDisplay>
					<Type>Display</Type>
					<Content>On Holidays</Content>
					<Style>BodytextCol1</Style>
				</TextDisplay>
			</List>
			<List>
				<TextDisplayOnHolidays>
					<Type>Display</Type>
					<Content>${HOL[HOLIDAY_CRITERIA].description}</Content>
					<Style>BodytextCol2</Style>
				</TextDisplayOnHolidays>
			</List>
		</ComboList>
	</Combo1>

	<Combo1>
		<Type>Combo</Type>
		<ComboList>
			<List>
				<TextDisplay>
					<Type>Display</Type>
					<Content>Remarks</Content>
					<Style>BodytextCol1</Style>
				</TextDisplay>
			</List>
			<List>
				<TextDisplayRemarks>
					<Type>Display</Type>
					<Content>${REMARKS}</Content>
					<Style>BodytextCol2</Style>
				</TextDisplayRemarks>
			</List>
		</ComboList>
	</Combo1>

	<Line>
		<Type>Line</Type>
		<Style>FBret_line</Style>
	</Line>

	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>

	<mba:authorization />

	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>

	<LineBreak1>
		<Type>LineBreak</Type>
	</LineBreak1>

	<BtnSubmit>
		<Type>Button</Type>
		<DisplayType>Submit</DisplayType>
		<Value>Submit</Value>
		<Style>selectButton</Style>
	</BtnSubmit>
	
	<helpPage>
	      <Type>HiddenDisplay</Type>
	      <Content>CreditCardRecurringPaymentPreview</Content>
     </helpPage>

	<SessKey><mba:out name="SESSION_KEY" object="cache" /></SessKey>
	
	<mba:mbparam />

</CreditCardRecurringPaymentPreview>