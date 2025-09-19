<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="/mbafns.tld"  %>
<%@ page buffer="128kb" %>
<%@ taglib prefix="cfn"  uri="http://java.sun.com/jsp/jstl/functions"  %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
<IMPSBENFFundsTransferConfirmation>
<NavigationHeader>
        <Type>Navigation</Type>
        <Title></Title>
        <ImgSrc>Finacle_Logo.png</ImgSrc>
        <Style></Style>
    </NavigationHeader> 
    
    <LogoutButton>
         <Type>Button</Type>
         <DisplayType>NavigationButton</DisplayType>
         <Alignment>Right</Alignment> 
         <Title>Logout</Title>
         <ImgSrc>logout_plain.png</ImgSrc>
         <Target Action="Logout">FutureBank_LoginTabPage</Target>
         <Style>10.2.1_LogoutButtonStyle</Style>
     </LogoutButton>    
    <BackButton>
        <Type>Button</Type>
        <DisplayType>NavigationButton</DisplayType>
        <Alignment>Left</Alignment> 
        <Title>Back</Title>
        <ImgSrc>back.png</ImgSrc>
        <Target Action="Cancel"></Target>
        <Style>10.2.1_LogoutButtonStyle_Back</Style>
    </BackButton>
    
      <DashBoard_MainHeader>
        <Type>Image</Type>
        <ImgSrc>tobbar_bg.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_LoginPage_Welcomeheader</Style>
    </DashBoard_MainHeader>
    
    <DashBoard_MainHeaderDisplay>
        <Type>Display</Type>
        <Content>Using IFSC and Account No</Content>
        <Style>FMB_10.2.1_LoginPage_WelcomeDisplay</Style>
    </DashBoard_MainHeaderDisplay>
    
    
       
    <mba:Help/>
    
     <DashBoard_SearchButton>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value></Value>                      
        <Style>FMB_10.2.1_LoginPage_SwitchUserButton_three</Style>
        <ImgSrc>More_icon.png</ImgSrc>
        <Target Action="Submit"></Target>
    </DashBoard_SearchButton>                 
   
    	<TransactionConfirmationSegment>
        <Type>SegmentControl</Type>                                                                                       
        <SegmentFrame X="10" Y="35" Width="300" Height="0" />    
        <TargetFrame X="0" Y="35" Width="320" Height="220" />       
        <Style>Hidden_Segment</Style>
        <Segments>
          <Segment>
            <Title></Title>                                                                               
               <Selected>1</Selected>
			   
    <SuccessPageForm_GenericView border="0">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericView" X="5" Y="40" Width="300" height="250"/>
        <Canvas>
            <Frame X="10" Y="40" Width="300" Height="230"
            Style=""/>
            <Column1>
                
                <GenericViewBackgroundImage>
                    <Type>Image</Type>
                    <ImgSrc>bg1.png</ImgSrc>
                    <AltText>Secure Lock</AltText>
                    <Frame X="0" Y="0" Width="300" Height="170" />
                    <Style>LockImageStyle</Style>
                </GenericViewBackgroundImage>
                
                 <SuccessPage_AccountDisplay>
                    <Type>Display</Type>
                    <Content>From</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="-15" Width="200" Height="60"/>
                </SuccessPage_AccountDisplay>
                
                <mba:set var="acct" value="${cfn:split(param.account,'|')[0] }"></mba:set>
                <SuccessPage_AccountValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out value="${cfn:split(param.account,'|')[0] }" entity="ACCOUNTID"/></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="170" Y="-15" Width="200" Height="60"/>
                </SuccessPage_AccountValueDisplay>
                
	
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="40" Width="320" Height="2" />
    			</seperator>
                
                
                
                <mba:set var="selectedBenfIndex" value="${BENF_NICKNAME}"></mba:set>
<mba:forEach items="${ValueObject3}" var="impsBeneficiary" varStatus="position">
<mba:set var="currentIndex" value="${position.index}"></mba:set>
<mba:choose>
<mba:when test="${selectedBenfIndex eq currentIndex}">
               
                
                <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
					<Content>Nick Name</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="30" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>                
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out value="${impsBeneficiary.benNickName}"/></Content>
                    
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="170" Y="30" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="80" Width="320" Height="2" />
    			</seperator>
                <MMID>
		<Type>HiddenDisplay</Type>
		<Content><mba:out value="${impsBeneficiary.bnfMmid}"/></Content>
	</MMID>
	<MobileNumber>
		<Type>HiddenDisplay</Type>
		<Content><mba:out value="${impsBeneficiary.bnfMobileNo}"/></Content>
	</MobileNumber>
		<BNF_ACCT_NUMBER>
		<Type>HiddenDisplay</Type>
		<Content>${impsBeneficiary.bnfAcid}</Content>
	</BNF_ACCT_NUMBER>
	<IFSCCode>
		<Type>HiddenDisplay</Type>
		<Content>${impsBeneficiary.ifscCode}</Content>
	</IFSCCode>
	</mba:when>
	</mba:choose>
	</mba:forEach>
               <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Amount</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="75" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content><mba:out value="${ENTRY_AMT}" entity="AMOUNT" /></Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="170" Y="75" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                
                <seperator>
                    <Type>Image</Type>
                    <ImgSrc>seperator.png</ImgSrc>
                    <AltText></AltText>
                    <Style></Style>
        			<Frame X="0" Y="120" Width="320" Height="2" />
    			</seperator>
                
                
               
                
                <SuccessPage_ReasonDisplay>
                    <Type>Display</Type>
                    <Content>Remarks</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="15" Y="110" Width="200" Height="60"/>
                </SuccessPage_ReasonDisplay>
                
                <SuccessPage_ReasonValueDisplay>
                    <Type>Display</Type>
                    <Content>${Remarks}</Content>
                    <Style>10.2.1_TransactionList_HeaderLabel</Style>
                    <Frame X="170" Y="110" Width="200" Height="60"/>
                </SuccessPage_ReasonValueDisplay>
                
                               
            </Column1>
        </Canvas>
    </SuccessPageForm_GenericView>
    
     </Segment>
         </Segments>
        </TransactionConfirmationSegment>
    
    <mba:authorization/>
	
	<SuccessPageForm_GenericView3 border="1">
	        <Type>Table</Type>
	        <Style></Style>
	        <Mode View="GenericView" X="40" Y="0" Width="280" Height="30"/>
	        <Canvas>
	            <Frame X="70" Y="415" Width="280" Height="30" Style=""/>
            <Column1>
        
    <BtnIMPSBenfFTConfirm>
        <Type>Button</Type>
        <DisplayType>Image</DisplayType>
        <Value>Submit</Value>
        <Frame X="90" Y="0" Width="60" Height="30" Style=""/>
	    <Style>Transaction_Confirmation_Button_Submit</Style>
        <ImgSrc>go_normal.png</ImgSrc>
        <Target Action="Submit"></Target>
    </BtnIMPSBenfFTConfirm>
	</Column1>
	    </Canvas>
	</SuccessPageForm_GenericView3>
    <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
    <mba:mbparam/>
</IMPSBENFFundsTransferConfirmation>