<%@ include file="CommonInclude.jsp" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions"  %>

<c:choose>
	<c:when test="${param.searchName!=null and fn:length(param.searchName)!=0}">
	
	<c:set var="roottag" value="iPhone_AddNewBillerSearch" scope="request"></c:set>
	</c:when>
	<c:otherwise>
	<c:set var="roottag" value="iPhone_AddNewBillerInit"  scope="request"></c:set>
	</c:otherwise>
</c:choose>

<iPhone_AddNewBillerInit>
    
    
    
    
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
        <Target Action="Back"></Target>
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
        <Content>Biller List</Content>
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
    
    
    <DashBoard_MainHeader>
        <Type>Image</Type>
        <ImgSrc>tobbar_bg.png</ImgSrc>
        <AltText></AltText>
        <Style>FMB_10.2.1_LocationSrchTextfieldBGImageTwo</Style>
    </DashBoard_MainHeader>
    <c:if test="${roottag=='iPhone_AddNewBillerInit'}">
	    <searchName>
	        <Type>Text</Type>
	        <Title></Title>
	        <Value></Value>
	        <Placeholder>Name</Placeholder>
	        <Size></Size>
	        <Rqd>True</Rqd>
	        <Style>FMB_10.2.1_LocationSearchtextField</Style>
	    </searchName>
	    
	    
	    <Search>
	        <Type>Button</Type>
	        <DisplayType>Image</DisplayType>
	        <Value></Value>
	        <Style>FMB_10.2.1_LocationSearch_SearchButton</Style>
	        <ImgSrc>search.png</ImgSrc>
	        <Target Action="Submit"></Target>
	    </Search>
    </c:if>
    <mba:mbparam/>
    
    
    
    <TransactionList_MainTable border="0.1">
        <Type>Table</Type>
        <Style></Style>
        <Mode View="GenericViewInTable" X="4" Y="70" Width="312" Height="285"/>
        <c:set var="biller" value="null" />        
		<c:set var="count" value="0" />
		<c:forEach items="${ValueObject5}"  var="billerOriginal" varStatus="i" >
		
				<c:choose>
				<c:when test="${param.searchName ne null && fn:length(param.searchName)>0}">
					<c:if test="${fn:contains(fn:toLowerCase(billerOriginal.name),fn:toLowerCase(param.searchName))}">
						<c:set var="biller" value="${billerOriginal}">
						</c:set>
					</c:if>
				</c:when>
				<c:otherwise>
					<c:set var="biller" value="${billerOriginal}">
					</c:set>
				</c:otherwise>
			</c:choose>
	<c:if test="${biller!='null'}">
	
		<c:set var="count" value="1" />
        <Rec1>
            <Frame X="0" Y="0" Width="312" Height="50" Style="FMB_10.2.1_Accounts_TransactionList_TableRowLightGray" TargetURL="iPhone_AddNewBillerInit&amp;DetailsEntry=DetailsEntry&amp;BILLER_INDEX=${i.index }"/>
            <Column1>
                
                
                
                <TransactionList_Date>
                    <Type>Display</Type>
                    <Content>${biller.name }</Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
                    <Frame X="15" Y="-2" Width="120" Height="60"/>
                </TransactionList_Date>
                
                <TransactionList_Date>
                    <Type>Display</Type>
                    <Content>${biller.billerDesc }</Content>
                    <Style>FMB_10.2.1_Accounts_TransactionList_TableRowDisplayGray</Style>
                    <Frame X="15" Y="10" Width="120" Height="60"/>
                </TransactionList_Date>
                
                
                <ArrowImage>
                    <Type>Image</Type>
                    <ImgSrc>arrow.png</ImgSrc>
                    <AltText></AltText>
                    <Style>10.2.1_Dashboard_WelcomeImageStyle</Style>
                    <Frame X="290" Y="10" Width="7" Height="10"/>
                </ArrowImage>
                
                
                
            </Column1>
        </Rec1>
        </c:if>
        <c:set var="biller" value="null" />
        </c:forEach>
        
    </TransactionList_MainTable>
    <c:if test="${count=='0'}">
	 <jsp:forward page="iPhone_AddBillerAlert.jsp"></jsp:forward>
    </c:if>
    
    <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
	
    
</iPhone_AddNewBillerInit>